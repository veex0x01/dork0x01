#!/bin/bash

# ==============================================================================
# Script Name: Genius Dorker Pro - MEGA COMBINED Edition
# Description: Single-line mega dorks for maximum efficiency
# Author:      veex0x01
# GitHub:      @veex0x01
# Version:     4.0 MEGA
# ==============================================================================

# --- Colors for Professional Output ---
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
BOLD='\033[1m'
NC='\033[0m'

# --- Banner Function ---
print_banner() {
    clear
    echo -e "${CYAN}${BOLD}"
    echo "   _____            _        ___  ______  ___   ___  __    __  __"
    echo "  |  __ \          | |      / _ \ | ___ \|_  | / _ \/  |  /  |/  |"
    echo "  | |  | | ___  ___| | __  | | | || |_/ /  | || | | |\`| | \`| | \`| |"
    echo "  | |  | |/ _ \/ __| |/ /  | | | ||  __/   | || | | | | |  | |  | |"
    echo "  | |__| | (_) \__ \   <   | |_| || |   /\__/ /\ \_/ /_| |_/| |_/| |_"
    echo "  |_____/ \___/|___/_|\_\   \___/ \_|   \____/  \___/ \___/ \___/\___/"
    echo "                                                                       "
    echo -e "      ${YELLOW}Genius Dorker MEGA COMBINED v4.0 by veex0x01${NC}"
    echo -e "${BLUE}=====================================================================${NC}"
    echo ""
}

# --- Usage Helper ---
usage() {
    echo -e "${RED}[!] Usage: ./dork0x01_ultimate.sh <target> [options]${NC}"
    echo -e "${RED}[!] Example: ./dork0x01_ultimate.sh example.com${NC}"
    echo -e "${RED}[!] Example: ./dork0x01_ultimate.sh example.com --save mega_dorks.txt${NC}"
    echo ""
    echo -e "${YELLOW}Options:${NC}"
    echo -e "  --save <file>    Save output to file"
    echo -e "  --copy           Copy to clipboard (requires xclip or pbcopy)"
    exit 1
}

# --- Save to File Function ---
save_output() {
    if [ ! -z "$OUTPUT_FILE" ]; then
        echo "$1" >> "$OUTPUT_FILE"
    fi
}

# --- Copy to Clipboard Function ---
copy_to_clipboard() {
    if command -v xclip &> /dev/null; then
        echo "$1" | xclip -selection clipboard
        echo -e "${GREEN}[✓] Copied to clipboard using xclip${NC}"
    elif command -v pbcopy &> /dev/null; then
        echo "$1" | pbcopy
        echo -e "${GREEN}[✓] Copied to clipboard using pbcopy${NC}"
    else
        echo -e "${YELLOW}[!] xclip or pbcopy not found. Install for clipboard support.${NC}"
    fi
}

# --- Main Logic ---

TARGET=""
OUTPUT_FILE=""
COPY_CLIPBOARD=false

while [[ $# -gt 0 ]]; do
    case $1 in
        --save)
            OUTPUT_FILE="$2"
            shift 2
            ;;
        --copy)
            COPY_CLIPBOARD=true
            shift
            ;;
        -h|--help)
            print_banner
            usage
            ;;
        *)
            if [ -z "$TARGET" ]; then
                TARGET="$1"
            fi
            shift
            ;;
    esac
done

if [ -z "$TARGET" ]; then
    print_banner
    echo -e "${RED}[!] Target is missing!${NC}"
    echo -e "Enter target (e.g., example.com): \c"
    read input_target
    if [ -z "$input_target" ]; then
        usage
    else
        TARGET=$input_target
    fi
fi

if [ ! -z "$OUTPUT_FILE" ]; then
    echo "# Genius Dorker Pro MEGA COMBINED - Results for $TARGET" > "$OUTPUT_FILE"
    echo "# Generated on: $(date)" >> "$OUTPUT_FILE"
    echo "# Each dork combines ALL extensions/patterns for maximum efficiency" >> "$OUTPUT_FILE"
    echo "" >> "$OUTPUT_FILE"
fi

print_banner
echo -e "${GREEN}[+] Target Set: ${BOLD}$TARGET${NC}"
if [ ! -z "$OUTPUT_FILE" ]; then
    echo -e "${GREEN}[+] Output File: ${BOLD}$OUTPUT_FILE${NC}"
fi
echo -e "${BLUE}[+] Generating MEGA COMBINED Dorks...${NC}"
echo -e "${YELLOW}[!] Each dork combines ALL patterns for that category!${NC}\n"

# =================================================================
# MEGA DORK 1: ALL DOCUMENT FILES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[1] 📄 ALL DOCUMENT FILES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL document extensions (50+ formats)${NC}\n"

DORK="site:$TARGET ext:doc | ext:docx | ext:docm | ext:dot | ext:dotx | ext:docb | ext:xls | ext:xlsx | ext:xlsm | ext:xlsb | ext:xlt | ext:xltx | ext:xltm | ext:xlam | ext:xla | ext:xlw | ext:ppt | ext:pptx | ext:pptm | ext:pot | ext:potx | ext:potm | ext:pps | ext:ppsx | ext:ppsm | ext:ppa | ext:ppam | ext:mdb | ext:accdb | ext:mde | ext:accde | ext:mda | ext:mdw | ext:mdf | ext:adn | ext:accdr | ext:accdt | ext:pub | ext:mpp | ext:mpt | ext:mpx | ext:mpd | ext:pdf | ext:pdfa | ext:fdf | ext:xfdf | ext:odt | ext:ott | ext:odm | ext:oth | ext:ods | ext:ots | ext:sxc | ext:stc | ext:odp | ext:otp | ext:sxi | ext:sti | ext:odg | ext:otg | ext:odb | ext:odf | ext:rtf | ext:txt | ext:text | ext:ans | ext:asc | ext:srt | ext:sub | ext:csv | ext:tsv | ext:tab | ext:dat | ext:data | ext:wpd | ext:wp | ext:wp5 | ext:wp6 | ext:wp7 | ext:wps | ext:lwp | ext:sam | ext:123 | ext:wk1 | ext:wk3 | ext:wk4 | ext:pages | ext:numbers | ext:key"

echo -e "${RED}$DORK${NC}\n"
save_output "## [1] ALL DOCUMENT FILES"
save_output "$DORK"
save_output ""

if [ "$COPY_CLIPBOARD" = true ]; then
    copy_to_clipboard "$DORK"
fi

# =================================================================
# MEGA DORK 2: ALL CONFIGURATION FILES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[2] ⚙️  ALL CONFIGURATION & SYSTEM FILES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL configuration file types${NC}\n"

DORK="site:$TARGET ext:conf | ext:config | ext:cfg | ext:ini | ext:cnf | ext:inf | ext:cf | ext:properties | ext:env | ext:environment | ext:yml | ext:yaml | ext:toml | ext:json | ext:jsn | ext:xml | ext:xsd | ext:xsl | ext:xslt | ext:dtd | ext:rdf | ext:atom | ext:rss | ext:reg | ext:bat | ext:cmd | ext:ps1 | ext:psm1 | ext:vbs | ext:vbe | ext:wsf | ext:wsh | ext:sh | ext:bash | ext:bashrc | ext:zsh | ext:zshrc | ext:profile | ext:rc | ext:htaccess | ext:htpasswd | ext:httpd | ext:git | ext:gitignore | ext:gitconfig | ext:gitmodules | ext:svn | ext:dockerignore | ext:kubeconfig | inurl:.htaccess | inurl:.htpasswd | inurl:nginx.conf | inurl:database.yml | inurl:db.ini | inurl:db.conf | inurl:my.cnf | inurl:my.ini | inurl:config.php | inurl:settings.php | inurl:config.inc | inurl:app.config | inurl:web.config | inurl:.git | inurl:.svn | inurl:Dockerfile | inurl:docker-compose"

echo -e "${RED}$DORK${NC}\n"
save_output "## [2] ALL CONFIGURATION FILES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 3: ALL DATABASE FILES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[3] 🗄️  ALL DATABASE & SQL FILES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL database file formats${NC}\n"

DORK="site:$TARGET ext:sql | ext:mysql | ext:pgsql | ext:psql | ext:sqlproj | ext:mdf | ext:ldf | ext:ndf | ext:bak | ext:trn | ext:sqlite | ext:sqlite3 | ext:db | ext:db3 | ext:s3db | ext:sl3 | ext:mdb | ext:accdb | ext:mde | ext:accde | ext:accdr | ext:accdt | ext:ora | ext:dbf | ext:dmp | ext:dbs | ext:pgsql | ext:backup | ext:frm | ext:myd | ext:myi | ext:bson | ext:fp7 | ext:fp5 | ext:fmp12 | ext:nsf | ext:ntf | inurl:mysqldump | inurl:pg_dump | inurl:backup | inurl:db_backup | inurl:database_backup | inurl:sql_backup | inurl:mongodb | inurl:mongo"

echo -e "${RED}$DORK${NC}\n"
save_output "## [3] ALL DATABASE FILES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 4: ALL BACKUP & ARCHIVE FILES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[4] 💾 ALL BACKUP & ARCHIVE FILES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL backup and compression formats${NC}\n"

DORK="site:$TARGET ext:bak | ext:backup | ext:bkp | ext:bkf | ext:old | ext:orig | ext:save | ext:001 | ext:002 | ext:bak1 | ext:bak2 | ext:~ | ext:tmp | ext:temp | ext:cache | ext:swp | ext:swo | ext:swn | ext:zip | ext:zipx | ext:z01 | ext:z02 | ext:z03 | ext:rar | ext:r00 | ext:r01 | ext:r02 | ext:r03 | ext:rev | ext:tar | ext:tgz | ext:tar.gz | ext:tar.bz2 | ext:tar.xz | ext:tbz | ext:tbz2 | ext:gz | ext:gzip | ext:bz2 | ext:bzip2 | ext:xz | ext:7z | ext:7zip | ext:s7z | ext:cab | ext:msi | ext:msp | ext:iso | ext:img | ext:dmg | ext:ace | ext:arj | ext:arc | ext:lzh | ext:lha | ext:zoo | ext:pak | ext:jar | ext:war | ext:ear | ext:vmdk | ext:vdi | ext:vhd | ext:vhdx | ext:ova | ext:ovf | ext:qcow2 | ext:log.1 | ext:log.2 | ext:log.old | ext:log.bak"

echo -e "${RED}$DORK${NC}\n"
save_output "## [4] ALL BACKUP & ARCHIVE FILES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 5: ALL SOURCE CODE FILES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[5] 💻 ALL SOURCE CODE & PROGRAMMING FILES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL programming language extensions${NC}\n"

DORK="site:$TARGET ext:html | ext:htm | ext:xhtml | ext:shtml | ext:dhtml | ext:js | ext:jsx | ext:ts | ext:tsx | ext:mjs | ext:cjs | ext:coffee | ext:dart | ext:css | ext:scss | ext:sass | ext:less | ext:styl | ext:stylus | ext:php | ext:php3 | ext:php4 | ext:php5 | ext:php7 | ext:phps | ext:phtml | ext:pht | ext:inc | ext:asp | ext:aspx | ext:asmx | ext:ashx | ext:asax | ext:ascx | ext:axd | ext:asa | ext:jsp | ext:jspx | ext:jsw | ext:jsv | ext:jspf | ext:java | ext:class | ext:jar | ext:war | ext:ear | ext:jad | ext:py | ext:pyc | ext:pyo | ext:pyw | ext:pyx | ext:pyd | ext:pyz | ext:rb | ext:rbw | ext:rake | ext:gemspec | ext:ru | ext:pl | ext:pm | ext:cgi | ext:pod | ext:t | ext:c | ext:cc | ext:cpp | ext:cxx | ext:c++ | ext:h | ext:hh | ext:hpp | ext:hxx | ext:cs | ext:csx | ext:vb | ext:vbs | ext:vbproj | ext:csproj | ext:go | ext:mod | ext:sum | ext:rs | ext:rlib | ext:swift | ext:m | ext:mm | ext:kt | ext:kts | ext:scala | ext:sc | ext:r | ext:rdata | ext:rds | ext:mat | ext:sh | ext:bash | ext:zsh | ext:ksh | ext:csh | ext:tcsh | ext:lua | ext:hs | ext:lhs | ext:asm | ext:s | ext:a | ext:f | ext:f90 | ext:f95 | ext:for | ext:cob | ext:cbl | ext:lisp | ext:lsp | ext:cl | ext:el | ext:erl | ext:hrl | inurl:package.json | inurl:composer.json | inurl:requirements.txt | inurl:Gemfile | inurl:pom.xml | inurl:build.gradle"

echo -e "${RED}$DORK${NC}\n"
save_output "## [5] ALL SOURCE CODE FILES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 6: ALL LOG FILES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[6] 📝 ALL LOG & DEBUG FILES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL log file types${NC}\n"

DORK="site:$TARGET ext:log | ext:logger | ext:logs | ext:err | inurl:error_log | inurl:error.log | inurl:debug.log | inurl:debug | inurl:access.log | inurl:access_log | inurl:server.log | inurl:apache.log | inurl:nginx.log | inurl:app.log | inurl:application.log | inurl:laravel.log | inurl:symfony.log | inurl:system.log | inurl:audit.log | inurl:event.log | inurl:security.log | inurl:mysql.log | inurl:postgres.log | inurl:mongodb.log | inurl:query.log | inurl:ftp.log | inurl:mail.log | inurl:smtp.log | inurl:pop3.log | ext:log.1 | ext:log.2 | ext:log.old | ext:log.bak"

echo -e "${RED}$DORK${NC}\n"
save_output "## [6] ALL LOG FILES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 7: ALL CREDENTIAL FILES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[7] 🔑 ALL CREDENTIAL & KEY FILES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL credential and key file types${NC}\n"

DORK="site:$TARGET inurl:id_rsa | inurl:id_dsa | inurl:id_ecdsa | inurl:id_ed25519 | ext:pem | ext:key | ext:pgp | ext:gpg | ext:asc | ext:crt | ext:cer | ext:ca-bundle | ext:p7b | ext:p7c | ext:p7s | ext:der | ext:csr | ext:p12 | ext:pfx | ext:jks | ext:keystore | ext:kdbx | ext:kdb | ext:1pif | ext:psafe3 | ext:agilekeychain | ext:pwd | inurl:publickey | inurl:privatekey | inurl:password | inurl:passwords | inurl:credentials | inurl:auth | inurl:token | inurl:api_key | inurl:apikey | inurl:secret | inurl:.env | inurl:.aws | inurl:accessKeys | inurl:secret_key | inurl:oauth | inurl:jwt | inurl:bearer"

echo -e "${RED}$DORK${NC}\n"
save_output "## [7] ALL CREDENTIAL & KEY FILES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 8: ALL VULNERABILITY PARAMETERS COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[8] 🎯 ALL VULNERABILITY PARAMETERS - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL vulnerable parameters (SQLi, XSS, LFI, RFI, RCE, etc.)${NC}\n"

DORK="site:$TARGET inurl:id= | inurl:pid= | inurl:uid= | inurl:user_id= | inurl:userid= | inurl:page_id= | inurl:cat= | inurl:catid= | inurl:category= | inurl:prod= | inurl:product= | inurl:item= | inurl:action= | inurl:do= | inurl:view= | inurl:show= | inurl:display= | inurl:load= | inurl:query= | inurl:sql= | inurl:select= | inurl:report= | inurl:table= | inurl:column= | inurl:q= | inurl:s= | inurl:search= | inurl:keyword= | inurl:keywords= | inurl:name= | inurl:title= | inurl:comment= | inurl:message= | inurl:text= | inurl:data= | inurl:input= | inurl:value= | inurl:content= | inurl:body= | inurl:description= | inurl:file= | inurl:filename= | inurl:path= | inurl:folder= | inurl:dir= | inurl:directory= | inurl:document= | inurl:page= | inurl:pg= | inurl:include= | inurl:inc= | inurl:template= | inurl:style= | inurl:css= | inurl:layout= | inurl:theme= | inurl:skin= | inurl:url= | inurl:uri= | inurl:link= | inurl:src= | inurl:source= | inurl:redirect= | inurl:redir= | inurl:return= | inurl:returnurl= | inurl:ret= | inurl:next= | inurl:continue= | inurl:goto= | inurl:dest= | inurl:destination= | inurl:cmd= | inurl:command= | inurl:exec= | inurl:execute= | inurl:run= | inurl:system= | inurl:shell= | inurl:daemon= | inurl:process= | inurl:ping= | inurl:fetch= | inurl:get= | inurl:proxy= | inurl:request= | inurl:xml= | inurl:feed= | inurl:rss= | inurl:soap= | inurl:wsdl= | inurl:account= | inurl:profile= | inurl:order= | inurl:invoice= | inurl:ticket= | inurl:debug= | inurl:test= | inurl:admin= | inurl:root= | inurl:superuser= | inurl:upload | inurl:fileupload | inurl:file_upload | inurl:uploadfile | inurl:uploader"

echo -e "${RED}$DORK${NC}\n"
save_output "## [8] ALL VULNERABILITY PARAMETERS"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 9: ALL AUTHENTICATION & ADMIN PANELS COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[9] 🔐 ALL AUTHENTICATION & ADMIN PANELS - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL admin and login endpoints${NC}\n"

DORK="site:$TARGET inurl:admin | inurl:administrator | inurl:adm | inurl:root | inurl:superuser | inurl:dashboard | inurl:panel | inurl:control | inurl:controlpanel | inurl:cp | inurl:wp-admin | inurl:cpanel | inurl:plesk | inurl:webmaster | inurl:phpmyadmin | inurl:manager | inurl:management | inurl:admin_area | inurl:adminarea | inurl:admin-console | inurl:login | inurl:log-in | inurl:signin | inurl:sign-in | inurl:auth | inurl:user | inurl:users | inurl:member | inurl:members | inurl:account | inurl:portal | inurl:gateway | inurl:access | inurl:secure | inurl:private | inurl:authenticate | inurl:authentication | inurl:logon | inurl:sso | inurl:saml | inurl:reset | inurl:password-reset | inurl:forgot | inurl:forgot-password | inurl:recover | inurl:changepassword | inurl:change-password | inurl:resetpassword | inurl:newpassword | inurl:register | inurl:signup | inurl:sign-up | inurl:registration | inurl:join | inurl:create-account | inurl:newaccount | inurl:new-user | inurl:subscribe | inurl:logout | inurl:signout | inurl:sign-out | inurl:session | inurl:destroy | inurl:profile | inurl:settings | inurl:preferences | inurl:myaccount | inurl:my-account | inurl:pma | inurl:dbadmin | inurl:sqladmin | inurl:mysql | inurl:mongo-express | inurl:rockmongo | inurl:adminmongo | inurl:redis | inurl:redis-commander | inurl:phpredisadmin"

echo -e "${RED}$DORK${NC}\n"
save_output "## [9] ALL AUTHENTICATION & ADMIN PANELS"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 10: ALL EXPOSED SERVICES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[10] 🖥️  ALL EXPOSED SERVICES & DASHBOARDS - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL CI/CD, monitoring, and management tools${NC}\n"

DORK="site:$TARGET inurl:jenkins | inurl:gitlab | inurl:travis | inurl:circleci | inurl:circle | inurl:ci | inurl:teamcity | inurl:bamboo | inurl:registry | inurl:docker | inurl:v2/_catalog | inurl:harbor | inurl:kubernetes | inurl:k8s | inurl:grafana | inurl:kibana | inurl:app/kibana | inurl:9200 | inurl:elasticsearch | inurl:prometheus | inurl:alertmanager | inurl:nagios | inurl:zabbix | inurl:manager/html | inurl:jboss | inurl:wildfly | inurl:console | inurl:rabbitmq | inurl:consul | inurl:vault | inurl:airflow | inurl:jupyter | inurl:notebooks | intitle:\"Dashboard [Jenkins]\" | intitle:\"GitLab\" | intitle:\"TeamCity\" | intitle:\"Kubernetes Dashboard\" | intitle:\"Grafana\" | intitle:\"Kibana\" | intitle:\"Elasticsearch\" | intitle:\"Prometheus\" | intitle:\"Nagios\" | intitle:\"Zabbix\" | intitle:\"Apache Tomcat\" | intitle:\"JBoss\" | intitle:\"Oracle WebLogic\" | intitle:\"RabbitMQ Management\" | intitle:\"Consul\" | intitle:\"Airflow\" | intitle:\"Jupyter\" | intitle:\"Apache Status\" | intitle:\"Apache Server Status\" | intitle:\"nginx status\" | inurl:nginx_status"

echo -e "${RED}$DORK${NC}\n"
save_output "## [10] ALL EXPOSED SERVICES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 11: ALL API ENDPOINTS COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[11] 🔌 ALL API ENDPOINTS & DOCUMENTATION - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL API types and documentation${NC}\n"

DORK="site:$TARGET inurl:api | inurl:/api/ | inurl:/rest/ | inurl:/v1/ | inurl:/v2/ | inurl:/v3/ | inurl:/v4/ | inurl:graphql | inurl:/graphql/ | inurl:swagger | inurl:swagger-ui | inurl:api-docs | inurl:openapi | inurl:openapi.json | inurl:openapi.yaml | inurl:postman | inurl:collection.json | inurl:wsdl | ext:wsdl | inurl:?wsdl | inurl:services | inurl:apikey= | inurl:api_key= | inurl:key= | inurl:token= | inurl:webhook | inurl:webhooks | inurl:callback | inurl:health | inurl:status | inurl:ping | inurl:heartbeat | intitle:\"Swagger UI\" | intitle:\"GraphQL\" | intitle:\"API Documentation\" | intitle:\"API Reference\" | intitle:\"API Docs\""

echo -e "${RED}$DORK${NC}\n"
save_output "## [11] ALL API ENDPOINTS"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 12: ALL CLOUD SERVICES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[12] ☁️  ALL CLOUD SERVICES & BUCKETS - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL cloud providers and storage services${NC}\n"

DORK="site:s3.amazonaws.com \"$TARGET\" | site:*.s3.amazonaws.com \"$TARGET\" | site:s3-*.amazonaws.com \"$TARGET\" | site:blob.core.windows.net \"$TARGET\" | site:file.core.windows.net \"$TARGET\" | site:storage.googleapis.com \"$TARGET\" | site:storage.cloud.google.com \"$TARGET\" | site:*.storage.googleapis.com \"$TARGET\" | site:*.appspot.com \"$TARGET\" | site:*.digitaloceanspaces.com \"$TARGET\" | site:*.backblazeb2.com \"$TARGET\" | site:f*.backblazeb2.com \"$TARGET\" | site:*.wasabisys.com \"$TARGET\" | site:*.oss-cn-*.aliyuncs.com \"$TARGET\" | site:*.oraclecloud.com \"$TARGET\" | site:*.oci.oraclecloud.com \"$TARGET\" | site:*.cloud-object-storage.appdomain.cloud \"$TARGET\" | site:*.rackcdn.com \"$TARGET\" | site:*.r2.cloudflarestorage.com \"$TARGET\" | site:docs.google.com \"$TARGET\" | site:docs.google.com/spreadsheets \"$TARGET\" | site:docs.google.com/presentation \"$TARGET\" | site:docs.google.com/forms \"$TARGET\" | site:sites.google.com \"$TARGET\" | site:notion.so \"$TARGET\" | site:trello.com \"$TARGET\" | site:asana.com \"$TARGET\" | site:airtable.com \"$TARGET\" | site:monday.com \"$TARGET\" | site:*.atlassian.net \"$TARGET\" | site:confluence.*.com \"$TARGET\" | site:jira.*.com \"$TARGET\" | intitle:\"Index of\" (site:s3.amazonaws.com | site:blob.core.windows.net) \"$TARGET\""

echo -e "${RED}$DORK${NC}\n"
save_output "## [12] ALL CLOUD SERVICES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 13: ALL CODE REPOSITORIES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[13] 📦 ALL CODE REPOSITORIES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL code hosting and paste sites${NC}\n"

DORK="site:github.com \"$TARGET\" | site:gitlab.com \"$TARGET\" | site:bitbucket.org \"$TARGET\" | site:gist.github.com \"$TARGET\" | site:gitlab.com/snippets \"$TARGET\" | site:pastebin.com \"$TARGET\" | site:paste2.org \"$TARGET\" | site:dpaste.com \"$TARGET\" | site:ideone.com \"$TARGET\" | site:jsfiddle.net \"$TARGET\" | site:codepen.io \"$TARGET\" | site:repl.it \"$TARGET\" | site:glitch.com \"$TARGET\" | site:stackoverflow.com \"$TARGET\" | (site:github.com | site:gitlab.com | site:bitbucket.org) \"$TARGET\" (filename:config | filename:.env | filename:settings | password | api_key | secret | AKIA | AWS_ACCESS | AWS_SECRET)"

echo -e "${RED}$DORK${NC}\n"
save_output "## [13] ALL CODE REPOSITORIES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 14: ALL INFORMATION DISCLOSURE COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[14] 📋 ALL INFORMATION DISCLOSURE - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL error messages, directory listings, and leaks${NC}\n"

DORK="site:$TARGET intitle:\"Index of /\" | intitle:\"Directory listing for /\" | intitle:\"Index of\" intext:\"Parent Directory\" | intext:\"Fatal error\" | intext:\"Warning:\" | intext:\"Parse error\" | intext:\"SQL syntax\" | intext:\"mysql_fetch\" | intext:\"mysql_num_rows\" | intitle:\"Server Error\" | intext:\"Runtime Error\" | intext:\"ASP.NET\" | intext:\"Traceback (most recent call last)\" | intext:\"Django\" | intext:\"Exception\" | intext:\"at java.\" | intext:\"NullPointerException\" | intitle:\"Apache2 Ubuntu Default Page\" | intitle:\"Test Page for the Apache HTTP Server\" | intitle:\"Welcome to nginx!\" | intitle:\"IIS Windows Server\" | intitle:\"phpinfo()\" | intext:\"PHP Version\" | intext:\"Server:\" | intext:\"Apache/\" | intext:\"nginx/\" | intext:\"@$TARGET\" | intext:\"email\" | intext:\"contact\" | intext:\"employee\" | intext:\"staff\" | intext:\"team\" | intext:\"phone\" | intext:\"tel\" | intext:\"mobile\" | intext:\"fax\" | intext:\"address\" | intext:\"location\" | intext:\"office\" | intext:\"invoice\" | intext:\"payment\" | intext:\"billing\" | intext:\"credit card\" | intext:\"api_key\" | intext:\"apikey\" | intext:\"access_token\" | intext:\"secret_key\" | intext:\"Connection String\" | intext:\"Server=\" | intext:\"Database=\" | intext:\"192.168.\" | intext:\"10.0.\" | intext:\"172.16.\""

echo -e "${RED}$DORK${NC}\n"
save_output "## [14] ALL INFORMATION DISCLOSURE"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 15: ALL CMS VULNERABILITIES COMBINED
# =================================================================
echo -e "${YELLOW}${BOLD}[15] 📰 ALL CMS VULNERABILITIES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork with ALL CMS platforms (WordPress, Joomla, Drupal, etc.)${NC}\n"

DORK="site:$TARGET inurl:wp-config.php | inurl:wp-config.php.bak | inurl:wp-config.old | inurl:wp-config.txt | inurl:wp-admin | inurl:wp-login.php | inurl:wp-admin/install.php | inurl:wp-content | inurl:wp-content/uploads | inurl:wp-includes | inurl:wp-content/backup | inurl:backup-db | inurl:wordpress.sql | inurl:wp-content/debug.log | inurl:error_log | inurl:php_error.log | inurl:wp-content/plugins | inurl:wp-content/themes | inurl:xmlrpc.php | inurl:configuration.php | inurl:configuration.php.bak | inurl:config.php | inurl:administrator | inurl:/administrator/index.php | inurl:components | inurl:sites/default/files | inurl:sites/default/settings.php | inurl:/user/login | inurl:/admin | inurl:/node | inurl:sites/all/modules | inurl:CHANGELOG.txt | inurl:admin | inurl:index.php/admin | inurl:downloader | inurl:app/etc/local.xml | inurl:local.xml | inurl:adminps | inurl:backoffice | inurl:admin/index.php | inurl:wc-api | inurl:woocommerce | inurl:cart | inurl:typo3 | inurl:typo3conf | inurl:concrete | inurl:concrete5 | intitle:\"Index of\" (inurl:plugins | inurl:themes | inurl:components | inurl:modules) | intext:\"WordPress\" | intext:\"Joomla\" | intext:\"Drupal\" | intitle:\"Powered by WordPress\" | intitle:\"Powered by Joomla\""

echo -e "${RED}$DORK${NC}\n"
save_output "## [15] ALL CMS VULNERABILITIES"
save_output "$DORK"
save_output ""

# =================================================================
# MEGA DORK 16: ULTIMATE COMBINED - EVERYTHING
# =================================================================
echo -e "${YELLOW}${BOLD}[16] 🔥 ULTIMATE MEGA DORK - ABSOLUTELY EVERYTHING${NC}"
echo -e "${CYAN}Single dork combining EVERYTHING above (use with caution - may timeout)${NC}\n"

ULTIMATE="site:$TARGET (ext:doc | ext:docx | ext:xls | ext:xlsx | ext:ppt | ext:pptx | ext:pdf | ext:odt | ext:ods | ext:odp | ext:csv | ext:txt | ext:rtf | ext:sql | ext:db | ext:sqlite | ext:mdb | ext:bak | ext:backup | ext:old | ext:zip | ext:tar | ext:gz | ext:rar | ext:7z | ext:conf | ext:config | ext:cfg | ext:ini | ext:env | ext:xml | ext:json | ext:yml | ext:log | ext:pem | ext:key | ext:crt) | site:$TARGET (inurl:admin | inurl:login | inurl:dashboard | inurl:api | inurl:config | inurl:backup | inurl:upload | inurl:download | inurl:password | inurl:credential | inurl:token | inurl:secret | inurl:key | inurl:id= | inurl:user= | inurl:file= | inurl:page= | inurl:redirect= | inurl:url= | inurl:cmd= | inurl:exec=) | (site:s3.amazonaws.com | site:blob.core.windows.net | site:storage.googleapis.com | site:github.com | site:gitlab.com | site:pastebin.com | site:docs.google.com | site:trello.com) \"$TARGET\""

echo -e "${RED}$ULTIMATE${NC}\n"
save_output "## [16] ULTIMATE COMBINED MEGA DORK"
save_output "$ULTIMATE"
save_output ""

# =================================================================
# BONUS: SENSITIVE KEYWORDS DORK
# =================================================================
echo -e "${YELLOW}${BOLD}[17] 🎁 BONUS: SENSITIVE KEYWORDS - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork targeting sensitive keywords in documents${NC}\n"

DORK="site:$TARGET (ext:pdf | ext:doc | ext:docx | ext:xls | ext:xlsx | ext:txt | ext:csv) (intext:password | intext:passwd | intext:pwd | intext:credentials | intext:username | intext:api_key | intext:secret | intext:token | intext:confidential | intext:internal | intext:private | intext:restricted | intext:sensitive | intext:not for distribution | intext:proprietary | intext:AKIA | intext:BEGIN RSA PRIVATE KEY | intext:BEGIN DSA PRIVATE KEY | intext:BEGIN EC PRIVATE KEY | intext:ssh-rsa | intext:mysql_connect | intext:mysqli_connect | intext:pg_connect | intext:MONGO_URI | intext:connectionString)"

echo -e "${RED}$DORK${NC}\n"
save_output "## [17] SENSITIVE KEYWORDS"
save_output "$DORK"
save_output ""

# =================================================================
# BONUS: DEVELOPER FILES DORK
# =================================================================
echo -e "${YELLOW}${BOLD}[18] 🎁 BONUS: DEVELOPER & TEST FILES - MEGA COMBINED${NC}"
echo -e "${CYAN}Single dork for development, test, and staging environments${NC}\n"

DORK="site:$TARGET (inurl:dev | inurl:development | inurl:test | inurl:testing | inurl:stage | inurl:staging | inurl:demo | inurl:sandbox | inurl:uat | inurl:qa | inurl:preprod | inurl:pre-prod | inurl:temp | inurl:tmp | inurl:backup | inurl:bak | inurl:old | inurl:new | inurl:beta | inurl:alpha | inurl:debug) (inurl:admin | inurl:login | inurl:config | inurl:setup | inurl:install | inurl:sql | inurl:db | inurl:database | ext:sql | ext:env | ext:config | ext:bak | intitle:\"Index of\")"

echo -e "${RED}$DORK${NC}\n"
save_output "## [18] DEVELOPER & TEST FILES"
save_output "$DORK"
save_output ""

# =================================================================
# FINAL OUTPUT
# =================================================================
echo -e "${BLUE}=====================================================================${NC}"
echo -e "${GREEN}${BOLD}✓ MEGA COMBINED Dork Generation Complete!${NC}\n"

if [ ! -z "$OUTPUT_FILE" ]; then
    TOTAL_DORKS=$(grep -c "^site:" "$OUTPUT_FILE" 2>/dev/null || echo "18")
    echo -e "${GREEN}[+] Results saved to: ${BOLD}$OUTPUT_FILE${NC}"
    echo -e "${GREEN}[+] Total mega dorks generated: ${BOLD}$TOTAL_DORKS${NC}"
fi

echo ""

echo -e "    ${RED}⚠ This tool is for educational and authorized security testing only${NC}"
echo ""
echo -e "${BLUE}=====================================================================${NC}"
echo -e "${CYAN}${BOLD}Genius Dorker MEGA COMBINED Edition v4.0${NC}"
echo -e "${CYAN}Created by veex0x01 | GitHub: @veex0x01${NC}"
echo -e "${BLUE}=====================================================================${NC}"
