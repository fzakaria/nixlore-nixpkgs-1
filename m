From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] azure-cli: refresh dependencies list
Date: Sat, 13 Jul 2024 14:51:00 +0000
Message-ID: <326840.patch.31cb98550531@nixpkgs.nixlore.dev>
In-Reply-To: <326840@nixpkgs.nixlore.dev>
References: <326840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326840/commits/31cb985505318841331b863993e20f281f9042c6
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azure-cli/package.nix | 74 +++++++--------------------
 1 file changed, 18 insertions(+), 56 deletions(-)

diff --git a/pkgs/by-name/az/azure-cli/package.nix b/pkgs/by-name/az/azure-cli/package.nix
index a823d69e2ab5..208f3e26e0a7 100644
--- a/pkgs/by-name/az/azure-cli/package.nix
+++ b/pkgs/by-name/az/azure-cli/package.nix
@@ -106,19 +106,16 @@ py.pkgs.toPythonApplication (
 
     nativeBuildInputs = [ installShellFiles ];
 
+    # Dependencies from:
+    # https://github.com/Azure/azure-cli/blob/azure-cli-2.62.0/src/azure-cli/setup.py#L52
+    # Please, keep ordered by upstream file order. It facilitates reviews.
     propagatedBuildInputs =
       with py.pkgs;
       [
         antlr4-python3-runtime
-        applicationinsights
-        argcomplete
-        asn1crypto
         azure-appconfiguration
         azure-batch
         azure-cli-core
-        azure-cli-telemetry
-        azure-common
-        azure-core
         azure-cosmos
         azure-data-tables
         azure-datalake-store
@@ -127,29 +124,24 @@ py.pkgs.toPythonApplication (
         azure-keyvault-certificates
         azure-keyvault-keys
         azure-keyvault-secrets
-        azure-loganalytics
         azure-mgmt-advisor
         azure-mgmt-apimanagement
         azure-mgmt-appconfiguration
         azure-mgmt-appcontainers
         azure-mgmt-applicationinsights
         azure-mgmt-authorization
-        azure-mgmt-batch
         azure-mgmt-batchai
+        azure-mgmt-batch
         azure-mgmt-billing
         azure-mgmt-botservice
         azure-mgmt-cdn
         azure-mgmt-cognitiveservices
         azure-mgmt-compute
-        azure-mgmt-consumption
         azure-mgmt-containerinstance
         azure-mgmt-containerregistry
         azure-mgmt-containerservice
-        azure-mgmt-core
         azure-mgmt-cosmosdb
         azure-mgmt-databoxedge
-        azure-mgmt-datalake-nspkg
-        azure-mgmt-datalake-store
         azure-mgmt-datamigration
         azure-mgmt-devtestlabs
         azure-mgmt-dns
@@ -164,8 +156,8 @@ py.pkgs.toPythonApplication (
         azure-mgmt-keyvault
         azure-mgmt-kusto
         azure-mgmt-loganalytics
-        azure-mgmt-managementgroups
         azure-mgmt-managedservices
+        azure-mgmt-managementgroups
         azure-mgmt-maps
         azure-mgmt-marketplaceordering
         azure-mgmt-media
@@ -175,81 +167,55 @@ py.pkgs.toPythonApplication (
         azure-mgmt-policyinsights
         azure-mgmt-privatedns
         azure-mgmt-rdbms
-        azure-mgmt-recoveryservices
         azure-mgmt-recoveryservicesbackup
-        azure-mgmt-redhatopenshift
+        azure-mgmt-recoveryservices
         azure-mgmt-redis
-        azure-mgmt-relay
+        azure-mgmt-redhatopenshift
         azure-mgmt-resource
         azure-mgmt-search
         azure-mgmt-security
         azure-mgmt-servicebus
-        azure-mgmt-servicefabric
         azure-mgmt-servicefabricmanagedclusters
         azure-mgmt-servicelinker
-        azure-mgmt-sql
+        azure-mgmt-servicefabric
         azure-mgmt-signalr
         azure-mgmt-sqlvirtualmachine
+        azure-mgmt-sql
         azure-mgmt-storage
         azure-mgmt-synapse
         azure-mgmt-trafficmanager
         azure-mgmt-web
+        azure-monitor-query
         azure-multiapi-storage
-        azure-nspkg
         azure-storage-common
-        azure-storage-blob
         azure-synapse-accesscontrol
         azure-synapse-artifacts
         azure-synapse-managedprivateendpoints
         azure-synapse-spark
-        bcrypt
-        certifi
-        cffi
         chardet
         colorama
-        cryptography
-        distro
+      ]
+      ++ lib.optional stdenv.isLinux distro
+      ++ [
         fabric
-        humanfriendly
-        idna
-        invoke
-        isodate
         javaproperties
-        jinja2
-        jmespath
         jsondiff
-        knack
-        markupsafe
-        msal-extensions
-        msal
-        msrest
-        msrestazure
-        oauthlib
         packaging
-        paramiko
-        pbr
-        pkginfo
-        portalocker
-        psutil
         pycomposefile
-        pycparser
         pygithub
-        pyjwt
         pynacl
-        pyopenssl
-        python-dateutil
-        requests-oauthlib
-        requests
         scp
         semver
-        setuptools
         six
         sshtunnel
         tabulate
         urllib3
-        wcwidth
         websocket-client
         xmltodict
+
+        # Other dependencies
+        pyopenssl # Used at: https://github.com/Azure/azure-cli/blob/azure-cli-2.62.0/src/azure-cli/azure/cli/command_modules/servicefabric/custom.py#L11
+        setuptools # ModuleNotFoundError: No module named 'pkg_resources'
       ]
       ++ lib.optionals (!withImmutableConfig) [
         # pip is required to install extensions locally, but it's not needed if
@@ -311,7 +277,6 @@ py.pkgs.toPythonApplication (
       "azure.datalake.store"
       "azure.graphrbac"
       "azure.keyvault"
-      "azure.loganalytics"
       "azure.mgmt.advisor"
       "azure.mgmt.apimanagement"
       "azure.mgmt.applicationinsights"
@@ -325,12 +290,10 @@ py.pkgs.toPythonApplication (
       "azure.mgmt.cdn"
       "azure.mgmt.cognitiveservices"
       "azure.mgmt.compute"
-      "azure.mgmt.consumption"
       "azure.mgmt.containerinstance"
       "azure.mgmt.containerregistry"
       "azure.mgmt.containerservice"
       "azure.mgmt.cosmosdb"
-      "azure.mgmt.datalake.store"
       "azure.mgmt.datamigration"
       "azure.mgmt.devtestlabs"
       "azure.mgmt.dns"
@@ -358,7 +321,6 @@ py.pkgs.toPythonApplication (
       "azure.mgmt.recoveryservices"
       "azure.mgmt.recoveryservicesbackup"
       "azure.mgmt.redis"
-      "azure.mgmt.relay"
       "azure.mgmt.resource"
       "azure.mgmt.search"
       "azure.mgmt.security"
@@ -370,7 +332,7 @@ py.pkgs.toPythonApplication (
       "azure.mgmt.storage"
       "azure.mgmt.trafficmanager"
       "azure.mgmt.web"
-      "azure.storage.blob"
+      "azure.monitor.query"
       "azure.storage.common"
     ];
 
