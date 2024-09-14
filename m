From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gpt-researcher: init at 3.0.7
Date: Sat, 14 Sep 2024 22:42:51 +0000
Message-ID: <341928.patch.403e53880a3d@nixpkgs.nixlore.dev>
In-Reply-To: <341928@nixpkgs.nixlore.dev>
References: <341928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341928/commits/403e53880a3dcf7f5529eae66b3ce9759223c1a3
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gpt-researcher/package.nix    |   70 +
 .../python-modules/htmldocx/default.nix       |   41 +
 .../python-modules/permchain/default.nix      |   37 +
 .../python-modules/tavily-python/default.nix  |   44 +
 pkgs/top-level/python-packages.nix            | 2207 +++++++++++------
 5 files changed, 1689 insertions(+), 710 deletions(-)
 create mode 100644 pkgs/by-name/gp/gpt-researcher/package.nix
 create mode 100644 pkgs/development/python-modules/htmldocx/default.nix
 create mode 100644 pkgs/development/python-modules/permchain/default.nix
 create mode 100644 pkgs/development/python-modules/tavily-python/default.nix

diff --git a/pkgs/by-name/gp/gpt-researcher/package.nix b/pkgs/by-name/gp/gpt-researcher/package.nix
new file mode 100644
index 000000000000..895356433952
--- /dev/null
+++ b/pkgs/by-name/gp/gpt-researcher/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "gpt-researcher";
+  version = "3.0.7";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "assafelovic";
+    repo = "gpt-researcher";
+    rev = "v${version}";
+    hash = "sha256-XCSZrN8pmiNg14umqOAR0zRHvVdQAN/symeYIlDOB4c=";
+  };
+
+  build-system = [
+    python3.pkgs.poetry-core
+  ];
+
+  dependencies = with python3.pkgs; [
+    aiofiles
+    arxiv
+    beautifulsoup4
+    colorama
+    duckduckgo-search
+    fastapi
+    htmldocx
+    jinja2
+    langchain
+    langchain-community
+    langchain-openai
+    langgraph
+    lxml
+    markdown
+    md2pdf
+    mistune
+    openai
+    permchain
+    pydantic
+    pymupdf
+    python-docx
+    python-dotenv
+    python-multipart
+    pyyaml
+    requests
+    sqlalchemy
+    tavily-python
+    tiktoken
+    unstructured
+    uvicorn
+  ];
+
+  pythonImportsCheck = [
+    "gpt_researcher"
+  ];
+
+  meta = {
+    description = "LLM based autonomous agent that does online comprehensive research on any given topic";
+    homepage = "https://github.com/assafelovic/gpt-researcher";
+    license = with lib.licenses; [
+      asl20
+      mit
+    ];
+    maintainers = with lib.maintainers; [ happysalada ];
+    mainProgram = "gpt-researcher";
+  };
+}
diff --git a/pkgs/development/python-modules/htmldocx/default.nix b/pkgs/development/python-modules/htmldocx/default.nix
new file mode 100644
index 000000000000..b2c59711acc8
--- /dev/null
+++ b/pkgs/development/python-modules/htmldocx/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  beautifulsoup4,
+  python-docx,
+}:
+
+buildPythonPackage rec {
+  pname = "htmldocx";
+  version = "0.0.6";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-tLzsiV+G16UP/HEzyiTYXCTzYU2ys30zow2dBGVKVIY=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    beautifulsoup4
+    python-docx
+  ];
+
+  pythonImportsCheck = [
+    "htmldocx"
+  ];
+
+  meta = {
+    description = "Convert html to docx";
+    homepage = "https://pypi.org/project/htmldocx";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/permchain/default.nix b/pkgs/development/python-modules/permchain/default.nix
new file mode 100644
index 000000000000..ad6f22dbfcfc
--- /dev/null
+++ b/pkgs/development/python-modules/permchain/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  langchain,
+}:
+
+buildPythonPackage rec {
+  pname = "permchain";
+  version = "0.0.8";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-vp9tTa1v1oUP3E1xGM/KD2BpkoNgN2xRkb3Lei0ehMI=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    langchain
+  ];
+
+  pythonImportsCheck = [
+    "permchain"
+  ];
+
+  meta = {
+    description = "Permchain";
+    homepage = "https://pypi.org/project/permchain";
+    license = with lib.licenses; [ elastic20 mit ];
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/tavily-python/default.nix b/pkgs/development/python-modules/tavily-python/default.nix
new file mode 100644
index 000000000000..970e7f2b4b28
--- /dev/null
+++ b/pkgs/development/python-modules/tavily-python/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  httpx,
+  requests,
+  tiktoken,
+}:
+
+buildPythonPackage rec {
+  pname = "tavily-python";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "tavily_python";
+    inherit version;
+    hash = "sha256-5FFwQd0TXxcYWNfmWnyuCFWXhxu9waE9J5kKy1NuVcM=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    httpx
+    requests
+    tiktoken
+  ];
+
+  pythonImportsCheck = [
+    "tavily"
+  ];
+
+  meta = {
+    description = "Python wrapper for the Tavily API";
+    homepage = "https://pypi.org/project/tavily-python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fa6c77666d55..3225544e5f9e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10,15 +10,21 @@ self: super: with self; {
 
   bootstrap = lib.recurseIntoAttrs {
     flit-core = toPythonModule (callPackage ../development/python-modules/bootstrap/flit-core { });
-    installer = toPythonModule (callPackage ../development/python-modules/bootstrap/installer {
-      inherit (bootstrap) flit-core;
-    });
-    build = toPythonModule (callPackage ../development/python-modules/bootstrap/build {
-      inherit (bootstrap) flit-core installer;
-    });
-    packaging = toPythonModule (callPackage ../development/python-modules/bootstrap/packaging {
-      inherit (bootstrap) flit-core installer;
-    });
+    installer = toPythonModule (
+      callPackage ../development/python-modules/bootstrap/installer {
+        inherit (bootstrap) flit-core;
+      }
+    );
+    build = toPythonModule (
+      callPackage ../development/python-modules/bootstrap/build {
+        inherit (bootstrap) flit-core installer;
+      }
+    );
+    packaging = toPythonModule (
+      callPackage ../development/python-modules/bootstrap/packaging {
+        inherit (bootstrap) flit-core installer;
+      }
+    );
   };
 
   setuptools = callPackage ../development/python-modules/setuptools { };
@@ -141,15 +147,25 @@ self: super: with self; {
 
   aio-geojson-client = callPackage ../development/python-modules/aio-geojson-client { };
 
-  aio-geojson-generic-client = callPackage ../development/python-modules/aio-geojson-generic-client { };
+  aio-geojson-generic-client =
+    callPackage ../development/python-modules/aio-geojson-generic-client
+      { };
 
-  aio-geojson-geonetnz-quakes = callPackage ../development/python-modules/aio-geojson-geonetnz-quakes { };
+  aio-geojson-geonetnz-quakes =
+    callPackage ../development/python-modules/aio-geojson-geonetnz-quakes
+      { };
 
-  aio-geojson-geonetnz-volcano = callPackage ../development/python-modules/aio-geojson-geonetnz-volcano { };
+  aio-geojson-geonetnz-volcano =
+    callPackage ../development/python-modules/aio-geojson-geonetnz-volcano
+      { };
 
-  aio-geojson-nsw-rfs-incidents = callPackage ../development/python-modules/aio-geojson-nsw-rfs-incidents { };
+  aio-geojson-nsw-rfs-incidents =
+    callPackage ../development/python-modules/aio-geojson-nsw-rfs-incidents
+      { };
 
-  aio-geojson-usgs-earthquakes = callPackage ../development/python-modules/aio-geojson-usgs-earthquakes { };
+  aio-geojson-usgs-earthquakes =
+    callPackage ../development/python-modules/aio-geojson-usgs-earthquakes
+      { };
 
   aio-georss-client = callPackage ../development/python-modules/aio-georss-client { };
 
@@ -539,10 +555,12 @@ self: super: with self; {
 
   algebraic-data-types = callPackage ../development/python-modules/algebraic-data-types { };
 
-  aligator = toPythonModule (pkgs.aligator.override {
-    python3Packages = self;
-    pythonSupport = true;
-  });
+  aligator = toPythonModule (
+    pkgs.aligator.override {
+      python3Packages = self;
+      pythonSupport = true;
+    }
+  );
 
   alive-progress = callPackage ../development/python-modules/alive-progress { };
 
@@ -566,7 +584,9 @@ self: super: with self; {
 
   allure-python-commons = callPackage ../development/python-modules/allure-python-commons { };
 
-  allure-python-commons-test = callPackage ../development/python-modules/allure-python-commons-test { };
+  allure-python-commons-test =
+    callPackage ../development/python-modules/allure-python-commons-test
+      { };
 
   allure-pytest = callPackage ../development/python-modules/allure-pytest { };
 
@@ -610,7 +630,9 @@ self: super: with self; {
 
   androguard = callPackage ../development/python-modules/androguard { };
 
-  anel-pwrctrl-homeassistant = callPackage ../development/python-modules/anel-pwrctrl-homeassistant { };
+  anel-pwrctrl-homeassistant =
+    callPackage ../development/python-modules/anel-pwrctrl-homeassistant
+      { };
 
   angr = callPackage ../development/python-modules/angr { };
 
@@ -740,7 +762,9 @@ self: super: with self; {
 
   apptools = callPackage ../development/python-modules/apptools { };
 
-  appthreat-vulnerability-db = callPackage ../development/python-modules/appthreat-vulnerability-db { };
+  appthreat-vulnerability-db =
+    callPackage ../development/python-modules/appthreat-vulnerability-db
+      { };
 
   apricot-select = callPackage ../development/python-modules/apricot-select { };
 
@@ -994,7 +1018,9 @@ self: super: with self; {
 
   atomicwrites = callPackage ../development/python-modules/atomicwrites { };
 
-  atomicwrites-homeassistant = callPackage ../development/python-modules/atomicwrites-homeassistant { };
+  atomicwrites-homeassistant =
+    callPackage ../development/python-modules/atomicwrites-homeassistant
+      { };
 
   atomman = callPackage ../development/python-modules/atomman { };
 
@@ -1018,7 +1044,8 @@ self: super: with self; {
 
   audio-metadata = callPackage ../development/python-modules/audio-metadata { };
 
-  audioop-lts = if pythonAtLeast "3.13" then callPackage ../development/python-modules/audioop-lts { } else null;
+  audioop-lts =
+    if pythonAtLeast "3.13" then callPackage ../development/python-modules/audioop-lts { } else null;
 
   audioread = callPackage ../development/python-modules/audioread { };
 
@@ -1029,7 +1056,12 @@ self: super: with self; {
   auditok = callPackage ../development/python-modules/auditok { };
 
   auditwheel = callPackage ../development/python-modules/auditwheel {
-    inherit (pkgs) bzip2 gnutar patchelf unzip;
+    inherit (pkgs)
+      bzip2
+      gnutar
+      patchelf
+      unzip
+      ;
   };
 
   augeas = callPackage ../development/python-modules/augeas {
@@ -1086,16 +1118,18 @@ self: super: with self; {
 
   autoslot = callPackage ../development/python-modules/autoslot { };
 
-  avahi = toPythonModule (pkgs.avahi.override {
-    inherit python;
-    withPython = true;
-  });
+  avahi = toPythonModule (
+    pkgs.avahi.override {
+      inherit python;
+      withPython = true;
+    }
+  );
 
   av = callPackage ../development/python-modules/av { };
 
   avea = callPackage ../development/python-modules/avea { };
 
- avidtools = callPackage ../development/python-modules/avidtools { };
+  avidtools = callPackage ../development/python-modules/avidtools { };
 
   avion = callPackage ../development/python-modules/avion { };
 
@@ -1137,7 +1171,9 @@ self: super: with self; {
 
   aws-sam-translator = callPackage ../development/python-modules/aws-sam-translator { };
 
-  aws-secretsmanager-caching = callPackage ../development/python-modules/aws-secretsmanager-caching { };
+  aws-secretsmanager-caching =
+    callPackage ../development/python-modules/aws-secretsmanager-caching
+      { };
 
   aws-sso-lib = callPackage ../development/python-modules/aws-sso-lib { };
 
@@ -1199,9 +1235,13 @@ self: super: with self; {
 
   azure-keyvault = callPackage ../development/python-modules/azure-keyvault { };
 
-  azure-keyvault-administration = callPackage ../development/python-modules/azure-keyvault-administration { };
+  azure-keyvault-administration =
+    callPackage ../development/python-modules/azure-keyvault-administration
+      { };
 
-  azure-keyvault-certificates = callPackage ../development/python-modules/azure-keyvault-certificates { };
+  azure-keyvault-certificates =
+    callPackage ../development/python-modules/azure-keyvault-certificates
+      { };
 
   azure-keyvault-keys = callPackage ../development/python-modules/azure-keyvault-keys { };
 
@@ -1219,11 +1259,15 @@ self: super: with self; {
 
   azure-mgmt-apimanagement = callPackage ../development/python-modules/azure-mgmt-apimanagement { };
 
-  azure-mgmt-appconfiguration = callPackage ../development/python-modules/azure-mgmt-appconfiguration { };
+  azure-mgmt-appconfiguration =
+    callPackage ../development/python-modules/azure-mgmt-appconfiguration
+      { };
 
   azure-mgmt-appcontainers = callPackage ../development/python-modules/azure-mgmt-appcontainers { };
 
-  azure-mgmt-applicationinsights = callPackage ../development/python-modules/azure-mgmt-applicationinsights { };
+  azure-mgmt-applicationinsights =
+    callPackage ../development/python-modules/azure-mgmt-applicationinsights
+      { };
 
   azure-mgmt-authorization = callPackage ../development/python-modules/azure-mgmt-authorization { };
 
@@ -1239,7 +1283,9 @@ self: super: with self; {
 
   azure-mgmt-cdn = callPackage ../development/python-modules/azure-mgmt-cdn { };
 
-  azure-mgmt-cognitiveservices = callPackage ../development/python-modules/azure-mgmt-cognitiveservices { };
+  azure-mgmt-cognitiveservices =
+    callPackage ../development/python-modules/azure-mgmt-cognitiveservices
+      { };
 
   azure-mgmt-commerce = callPackage ../development/python-modules/azure-mgmt-commerce { };
 
@@ -1249,11 +1295,17 @@ self: super: with self; {
 
   azure-mgmt-consumption = callPackage ../development/python-modules/azure-mgmt-consumption { };
 
-  azure-mgmt-containerinstance = callPackage ../development/python-modules/azure-mgmt-containerinstance { };
+  azure-mgmt-containerinstance =
+    callPackage ../development/python-modules/azure-mgmt-containerinstance
+      { };
 
-  azure-mgmt-containerregistry = callPackage ../development/python-modules/azure-mgmt-containerregistry { };
+  azure-mgmt-containerregistry =
+    callPackage ../development/python-modules/azure-mgmt-containerregistry
+      { };
 
-  azure-mgmt-containerservice = callPackage ../development/python-modules/azure-mgmt-containerservice { };
+  azure-mgmt-containerservice =
+    callPackage ../development/python-modules/azure-mgmt-containerservice
+      { };
 
   azure-mgmt-core = callPackage ../development/python-modules/azure-mgmt-core { };
 
@@ -1263,7 +1315,9 @@ self: super: with self; {
 
   azure-mgmt-datafactory = callPackage ../development/python-modules/azure-mgmt-datafactory { };
 
-  azure-mgmt-datalake-analytics = callPackage ../development/python-modules/azure-mgmt-datalake-analytics { };
+  azure-mgmt-datalake-analytics =
+    callPackage ../development/python-modules/azure-mgmt-datalake-analytics
+      { };
 
   azure-mgmt-datalake-nspkg = callPackage ../development/python-modules/azure-mgmt-datalake-nspkg { };
 
@@ -1271,7 +1325,9 @@ self: super: with self; {
 
   azure-mgmt-datamigration = callPackage ../development/python-modules/azure-mgmt-datamigration { };
 
-  azure-mgmt-deploymentmanager = callPackage ../development/python-modules/azure-mgmt-deploymentmanager { };
+  azure-mgmt-deploymentmanager =
+    callPackage ../development/python-modules/azure-mgmt-deploymentmanager
+      { };
 
   azure-mgmt-devspaces = callPackage ../development/python-modules/azure-mgmt-devspaces { };
 
@@ -1283,7 +1339,9 @@ self: super: with self; {
 
   azure-mgmt-eventhub = callPackage ../development/python-modules/azure-mgmt-eventhub { };
 
-  azure-mgmt-extendedlocation = callPackage ../development/python-modules/azure-mgmt-extendedlocation { };
+  azure-mgmt-extendedlocation =
+    callPackage ../development/python-modules/azure-mgmt-extendedlocation
+      { };
 
   azure-mgmt-frontdoor = callPackage ../development/python-modules/azure-mgmt-frontdoor { };
 
@@ -1297,7 +1355,9 @@ self: super: with self; {
 
   azure-mgmt-iothub = callPackage ../development/python-modules/azure-mgmt-iothub { };
 
-  azure-mgmt-iothubprovisioningservices = callPackage ../development/python-modules/azure-mgmt-iothubprovisioningservices { };
+  azure-mgmt-iothubprovisioningservices =
+    callPackage ../development/python-modules/azure-mgmt-iothubprovisioningservices
+      { };
 
   azure-mgmt-keyvault = callPackage ../development/python-modules/azure-mgmt-keyvault { };
 
@@ -1307,17 +1367,27 @@ self: super: with self; {
 
   azure-mgmt-logic = callPackage ../development/python-modules/azure-mgmt-logic { };
 
-  azure-mgmt-machinelearningcompute = callPackage ../development/python-modules/azure-mgmt-machinelearningcompute { };
+  azure-mgmt-machinelearningcompute =
+    callPackage ../development/python-modules/azure-mgmt-machinelearningcompute
+      { };
 
-  azure-mgmt-managedservices = callPackage ../development/python-modules/azure-mgmt-managedservices { };
+  azure-mgmt-managedservices =
+    callPackage ../development/python-modules/azure-mgmt-managedservices
+      { };
 
-  azure-mgmt-managementgroups = callPackage ../development/python-modules/azure-mgmt-managementgroups { };
+  azure-mgmt-managementgroups =
+    callPackage ../development/python-modules/azure-mgmt-managementgroups
+      { };
 
-  azure-mgmt-managementpartner = callPackage ../development/python-modules/azure-mgmt-managementpartner { };
+  azure-mgmt-managementpartner =
+    callPackage ../development/python-modules/azure-mgmt-managementpartner
+      { };
 
   azure-mgmt-maps = callPackage ../development/python-modules/azure-mgmt-maps { };
 
-  azure-mgmt-marketplaceordering = callPackage ../development/python-modules/azure-mgmt-marketplaceordering { };
+  azure-mgmt-marketplaceordering =
+    callPackage ../development/python-modules/azure-mgmt-marketplaceordering
+      { };
 
   azure-mgmt-media = callPackage ../development/python-modules/azure-mgmt-media { };
 
@@ -1325,31 +1395,45 @@ self: super: with self; {
 
   azure-mgmt-msi = callPackage ../development/python-modules/azure-mgmt-msi { };
 
-  azure-mgmt-mysqlflexibleservers = callPackage ../development/python-modules/azure-mgmt-mysqlflexibleservers { };
+  azure-mgmt-mysqlflexibleservers =
+    callPackage ../development/python-modules/azure-mgmt-mysqlflexibleservers
+      { };
 
   azure-mgmt-netapp = callPackage ../development/python-modules/azure-mgmt-netapp { };
 
   azure-mgmt-network = callPackage ../development/python-modules/azure-mgmt-network { };
 
-  azure-mgmt-notificationhubs = callPackage ../development/python-modules/azure-mgmt-notificationhubs { };
+  azure-mgmt-notificationhubs =
+    callPackage ../development/python-modules/azure-mgmt-notificationhubs
+      { };
 
   azure-mgmt-nspkg = callPackage ../development/python-modules/azure-mgmt-nspkg { };
 
   azure-mgmt-policyinsights = callPackage ../development/python-modules/azure-mgmt-policyinsights { };
 
-  azure-mgmt-postgresqlflexibleservers = callPackage ../development/python-modules/azure-mgmt-postgresqlflexibleservers { };
+  azure-mgmt-postgresqlflexibleservers =
+    callPackage ../development/python-modules/azure-mgmt-postgresqlflexibleservers
+      { };
 
-  azure-mgmt-powerbiembedded = callPackage ../development/python-modules/azure-mgmt-powerbiembedded { };
+  azure-mgmt-powerbiembedded =
+    callPackage ../development/python-modules/azure-mgmt-powerbiembedded
+      { };
 
   azure-mgmt-privatedns = callPackage ../development/python-modules/azure-mgmt-privatedns { };
 
   azure-mgmt-rdbms = callPackage ../development/python-modules/azure-mgmt-rdbms { };
 
-  azure-mgmt-recoveryservicesbackup = callPackage ../development/python-modules/azure-mgmt-recoveryservicesbackup { };
+  azure-mgmt-recoveryservicesbackup =
+    callPackage ../development/python-modules/azure-mgmt-recoveryservicesbackup
+      { };
 
-  azure-mgmt-recoveryservices = callPackage ../development/python-modules/azure-mgmt-recoveryservices { };
+  azure-mgmt-recoveryservices =
+    callPackage ../development/python-modules/azure-mgmt-recoveryservices
+      { };
 
-  azure-mgmt-redhatopenshift = callPackage ../development/python-modules/azure-mgmt-redhatopenshift { };
+  azure-mgmt-redhatopenshift =
+    callPackage ../development/python-modules/azure-mgmt-redhatopenshift
+      { };
 
   azure-mgmt-redis = callPackage ../development/python-modules/azure-mgmt-redis { };
 
@@ -1369,7 +1453,9 @@ self: super: with self; {
 
   azure-mgmt-servicefabric = callPackage ../development/python-modules/azure-mgmt-servicefabric { };
 
-  azure-mgmt-servicefabricmanagedclusters = callPackage ../development/python-modules/azure-mgmt-servicefabricmanagedclusters { };
+  azure-mgmt-servicefabricmanagedclusters =
+    callPackage ../development/python-modules/azure-mgmt-servicefabricmanagedclusters
+      { };
 
   azure-mgmt-servicelinker = callPackage ../development/python-modules/azure-mgmt-servicelinker { };
 
@@ -1377,7 +1463,9 @@ self: super: with self; {
 
   azure-mgmt-sql = callPackage ../development/python-modules/azure-mgmt-sql { };
 
-  azure-mgmt-sqlvirtualmachine = callPackage ../development/python-modules/azure-mgmt-sqlvirtualmachine { };
+  azure-mgmt-sqlvirtualmachine =
+    callPackage ../development/python-modules/azure-mgmt-sqlvirtualmachine
+      { };
 
   azure-mgmt-storage = callPackage ../development/python-modules/azure-mgmt-storage { };
 
@@ -1403,7 +1491,9 @@ self: super: with self; {
 
   azure-servicefabric = callPackage ../development/python-modules/azure-servicefabric { };
 
-  azure-servicemanagement-legacy = callPackage ../development/python-modules/azure-servicemanagement-legacy { };
+  azure-servicemanagement-legacy =
+    callPackage ../development/python-modules/azure-servicemanagement-legacy
+      { };
 
   azure-storage-blob = callPackage ../development/python-modules/azure-storage-blob { };
 
@@ -1411,7 +1501,9 @@ self: super: with self; {
 
   azure-storage-file = callPackage ../development/python-modules/azure-storage-file { };
 
-  azure-storage-file-datalake = callPackage ../development/python-modules/azure-storage-file-datalake { };
+  azure-storage-file-datalake =
+    callPackage ../development/python-modules/azure-storage-file-datalake
+      { };
 
   azure-storage-file-share = callPackage ../development/python-modules/azure-storage-file-share { };
 
@@ -1419,11 +1511,15 @@ self: super: with self; {
 
   azure-storage-queue = callPackage ../development/python-modules/azure-storage-queue { };
 
-  azure-synapse-accesscontrol = callPackage ../development/python-modules/azure-synapse-accesscontrol { };
+  azure-synapse-accesscontrol =
+    callPackage ../development/python-modules/azure-synapse-accesscontrol
+      { };
 
   azure-synapse-artifacts = callPackage ../development/python-modules/azure-synapse-artifacts { };
 
-  azure-synapse-managedprivateendpoints = callPackage ../development/python-modules/azure-synapse-managedprivateendpoints { };
+  azure-synapse-managedprivateendpoints =
+    callPackage ../development/python-modules/azure-synapse-managedprivateendpoints
+      { };
 
   azure-synapse-spark = callPackage ../development/python-modules/azure-synapse-spark { };
 
@@ -1437,16 +1533,20 @@ self: super: with self; {
 
   babelgladeextractor = callPackage ../development/python-modules/babelgladeextractor { };
 
-  babeltrace = toPythonModule (pkgs.babeltrace.override {
-    pythonPackages = self;
-    enablePython = true;
-  });
+  babeltrace = toPythonModule (
+    pkgs.babeltrace.override {
+      pythonPackages = self;
+      enablePython = true;
+    }
+  );
 
-  babeltrace2 = toPythonModule (pkgs.babeltrace2.override {
-    inherit (self) python;
-    pythonPackages = self;
-    enablePython = true;
-  });
+  babeltrace2 = toPythonModule (
+    pkgs.babeltrace2.override {
+      inherit (self) python;
+      pythonPackages = self;
+      enablePython = true;
+    }
+  );
 
   baize = callPackage ../development/python-modules/baize { };
 
@@ -1484,9 +1584,13 @@ self: super: with self; {
 
   backoff = callPackage ../development/python-modules/backoff { };
 
-  backports-datetime-fromisoformat = callPackage ../development/python-modules/backports-datetime-fromisoformat { };
+  backports-datetime-fromisoformat =
+    callPackage ../development/python-modules/backports-datetime-fromisoformat
+      { };
 
-  backports-entry-points-selectable = callPackage ../development/python-modules/backports-entry-points-selectable { };
+  backports-entry-points-selectable =
+    callPackage ../development/python-modules/backports-entry-points-selectable
+      { };
 
   backports-shutil-which = callPackage ../development/python-modules/backports-shutil-which { };
 
@@ -1576,10 +1680,11 @@ self: super: with self; {
 
   bch = callPackage ../development/python-modules/bch { };
 
-  bcrypt = if stdenv.hostPlatform.system == "i686-linux" then
-    callPackage ../development/python-modules/bcrypt/3.nix { }
-  else
-    callPackage ../development/python-modules/bcrypt { };
+  bcrypt =
+    if stdenv.hostPlatform.system == "i686-linux" then
+      callPackage ../development/python-modules/bcrypt/3.nix { }
+    else
+      callPackage ../development/python-modules/bcrypt { };
 
   bdffont = callPackage ../development/python-modules/bdffont { };
 
@@ -1717,7 +1822,9 @@ self: super: with self; {
 
   python-bitcoinlib = callPackage ../development/python-modules/python-bitcoinlib { };
 
-  bitcoin-utils-fork-minimal = callPackage ../development/python-modules/bitcoin-utils-fork-minimal { };
+  bitcoin-utils-fork-minimal =
+    callPackage ../development/python-modules/bitcoin-utils-fork-minimal
+      { };
 
   bitcoinrpc = callPackage ../development/python-modules/bitcoinrpc { };
 
@@ -1813,9 +1920,11 @@ self: super: with self; {
 
   bluetooth-auto-recovery = callPackage ../development/python-modules/bluetooth-auto-recovery { };
 
-  bluetooth-data-tools= callPackage ../development/python-modules/bluetooth-data-tools { };
+  bluetooth-data-tools = callPackage ../development/python-modules/bluetooth-data-tools { };
 
-  bluetooth-sensor-state-data = callPackage ../development/python-modules/bluetooth-sensor-state-data { };
+  bluetooth-sensor-state-data =
+    callPackage ../development/python-modules/bluetooth-sensor-state-data
+      { };
 
   blurhash = callPackage ../development/python-modules/blurhash { };
 
@@ -1855,10 +1964,12 @@ self: super: with self; {
 
   # Build boost for this specific Python version
   # TODO: use separate output for libboost_python.so
-  boost = toPythonModule (pkgs.boost.override {
-    inherit (self) python numpy;
-    enablePython = true;
-  });
+  boost = toPythonModule (
+    pkgs.boost.override {
+      inherit (self) python numpy;
+      enablePython = true;
+    }
+  );
 
   borb = callPackage ../development/python-modules/borb { };
 
@@ -2042,10 +2153,12 @@ self: super: with self; {
 
   cachy = callPackage ../development/python-modules/cachy { };
 
-  caffe = toPythonModule (pkgs.caffe.override {
-    pythonSupport = true;
-    inherit (self) python numpy boost;
-  });
+  caffe = toPythonModule (
+    pkgs.caffe.override {
+      pythonSupport = true;
+      inherit (self) python numpy boost;
+    }
+  );
 
   caio = callPackage ../development/python-modules/caio { };
 
@@ -2108,13 +2221,18 @@ self: super: with self; {
 
   casa-formats-io = callPackage ../development/python-modules/casa-formats-io { };
 
-  casadi = toPythonModule (pkgs.casadi.override { pythonSupport = true; python3Packages = self; });
+  casadi = toPythonModule (
+    pkgs.casadi.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   casbin = callPackage ../development/python-modules/casbin { };
 
   cashaddress = callPackage ../development/python-modules/cashaddress { };
 
-  cashews = callPackage ../development/python-modules/cashews {  };
+  cashews = callPackage ../development/python-modules/cashews { };
 
   cassandra-driver = callPackage ../development/python-modules/cassandra-driver { };
 
@@ -2165,10 +2283,12 @@ self: super: with self; {
 
   cexprtk = callPackage ../development/python-modules/cexprtk { };
 
-  coal = toPythonModule (pkgs.coal.override {
-    pythonSupport = true;
-    python3Packages = self;
-  });
+  coal = toPythonModule (
+    pkgs.coal.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   coffea = callPackage ../development/python-modules/coffea { };
 
@@ -2192,7 +2312,7 @@ self: super: with self; {
 
   connio = callPackage ../development/python-modules/connio { };
 
-  conway-polynomials = callPackage ../development/python-modules/conway-polynomials {};
+  conway-polynomials = callPackage ../development/python-modules/conway-polynomials { };
 
   correctionlib = callPackage ../development/python-modules/correctionlib { };
 
@@ -2256,7 +2376,9 @@ self: super: with self; {
 
   chacha20poly1305 = callPackage ../development/python-modules/chacha20poly1305 { };
 
-  chacha20poly1305-reuseable = callPackage ../development/python-modules/chacha20poly1305-reuseable { };
+  chacha20poly1305-reuseable =
+    callPackage ../development/python-modules/chacha20poly1305-reuseable
+      { };
 
   chai = callPackage ../development/python-modules/chai { };
 
@@ -2766,10 +2888,12 @@ self: super: with self; {
 
   crochet = callPackage ../development/python-modules/crochet { };
 
-  crocoddyl = toPythonModule (pkgs.crocoddyl.override {
-    pythonSupport = true;
-    python3Packages = self;
-  });
+  crocoddyl = toPythonModule (
+    pkgs.crocoddyl.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   cron-descriptor = callPackage ../development/python-modules/cron-descriptor { };
 
@@ -2807,9 +2931,9 @@ self: super: with self; {
 
   crytic-compile = callPackage ../development/python-modules/crytic-compile { };
 
-  cson  = callPackage ../development/python-modules/cson { };
+  cson = callPackage ../development/python-modules/cson { };
 
-  csrmesh  = callPackage ../development/python-modules/csrmesh { };
+  csrmesh = callPackage ../development/python-modules/csrmesh { };
 
   cssbeautifier = callPackage ../development/python-modules/cssbeautifier { };
 
@@ -2856,11 +2980,13 @@ self: super: with self; {
   cucumber-tag-expressions = callPackage ../development/python-modules/cucumber-tag-expressions { };
 
   cupy = callPackage ../development/python-modules/cupy {
-    cudaPackages = pkgs.cudaPackages.overrideScope (cu-fi: _: {
-      # CuDNN 9 is not supported:
-      # https://github.com/cupy/cupy/issues/8215
-      cudnn = cu-fi.cudnn_8_9;
-    });
+    cudaPackages = pkgs.cudaPackages.overrideScope (
+      cu-fi: _: {
+        # CuDNN 9 is not supported:
+        # https://github.com/cupy/cupy/issues/8215
+        cudnn = cu-fi.cudnn_8_9;
+      }
+    );
   };
 
   curio = callPackage ../development/python-modules/curio { };
@@ -2931,7 +3057,9 @@ self: super: with self; {
 
   cython_0 = callPackage ../development/python-modules/cython/0.nix { };
 
-  cython-test-exception-raiser = callPackage ../development/python-modules/cython-test-exception-raiser { };
+  cython-test-exception-raiser =
+    callPackage ../development/python-modules/cython-test-exception-raiser
+      { };
 
   cytoolz = callPackage ../development/python-modules/cytoolz { };
 
@@ -3396,7 +3524,7 @@ self: super: with self; {
 
   dissononce = callPackage ../development/python-modules/dissononce { };
 
-  dist-meta  = callPackage ../development/python-modules/dist-meta { };
+  dist-meta = callPackage ../development/python-modules/dist-meta { };
 
   distlib = callPackage ../development/python-modules/distlib { };
 
@@ -3408,7 +3536,8 @@ self: super: with self; {
 
   distro = callPackage ../development/python-modules/distro { };
 
-  distutils = if pythonOlder "3.12" then null else callPackage ../development/python-modules/distutils { };
+  distutils =
+    if pythonOlder "3.12" then null else callPackage ../development/python-modules/distutils { };
 
   distutils-extra = callPackage ../development/python-modules/distutils-extra { };
 
@@ -3486,7 +3615,9 @@ self: super: with self; {
 
   django-compressor = callPackage ../development/python-modules/django-compressor { };
 
-  django-compression-middleware = callPackage ../development/python-modules/django-compression-middleware { };
+  django-compression-middleware =
+    callPackage ../development/python-modules/django-compression-middleware
+      { };
 
   django-configurations = callPackage ../development/python-modules/django-configurations { };
 
@@ -3518,11 +3649,15 @@ self: super: with self; {
 
   django-debug-toolbar = callPackage ../development/python-modules/django-debug-toolbar { };
 
-  django-dynamic-preferences = callPackage ../development/python-modules/django-dynamic-preferences { };
+  django-dynamic-preferences =
+    callPackage ../development/python-modules/django-dynamic-preferences
+      { };
 
   django-elasticsearch-dsl = callPackage ../development/python-modules/django-elasticsearch-dsl { };
 
-  django-encrypted-model-fields = callPackage ../development/python-modules/django-encrypted-model-fields { };
+  django-encrypted-model-fields =
+    callPackage ../development/python-modules/django-encrypted-model-fields
+      { };
 
   django-environ = callPackage ../development/python-modules/django-environ { };
 
@@ -3536,15 +3671,21 @@ self: super: with self; {
 
   django-formtools = callPackage ../development/python-modules/django-formtools { };
 
-  django-formset-js-improved = callPackage ../development/python-modules/django-formset-js-improved { };
+  django-formset-js-improved =
+    callPackage ../development/python-modules/django-formset-js-improved
+      { };
 
   django-fsm = callPackage ../development/python-modules/django-fsm { };
 
-  django-graphiql-debug-toolbar = callPackage ../development/python-modules/django-graphiql-debug-toolbar { };
+  django-graphiql-debug-toolbar =
+    callPackage ../development/python-modules/django-graphiql-debug-toolbar
+      { };
 
   django-gravatar2 = callPackage ../development/python-modules/django-gravatar2 { };
 
-  django-google-analytics-app = callPackage ../development/python-modules/django-google-analytics-app { };
+  django-google-analytics-app =
+    callPackage ../development/python-modules/django-google-analytics-app
+      { };
 
   django-guardian = callPackage ../development/python-modules/django-guardian { };
 
@@ -3582,7 +3723,9 @@ self: super: with self; {
 
   django-logentry-admin = callPackage ../development/python-modules/django-logentry-admin { };
 
-  django-login-required-middleware = callPackage ../development/python-modules/django-login-required-middleware { };
+  django-login-required-middleware =
+    callPackage ../development/python-modules/django-login-required-middleware
+      { };
 
   django-localflavor = callPackage ../development/python-modules/django-localflavor { };
 
@@ -3636,7 +3779,9 @@ self: super: with self; {
 
   django-polymorphic = callPackage ../development/python-modules/django-polymorphic { };
 
-  django-postgresql-netfields = callPackage ../development/python-modules/django-postgresql-netfields { };
+  django-postgresql-netfields =
+    callPackage ../development/python-modules/django-postgresql-netfields
+      { };
 
   django-prometheus = callPackage ../development/python-modules/django-prometheus { };
 
@@ -3678,21 +3823,33 @@ self: super: with self; {
 
   djangorestframework = callPackage ../development/python-modules/djangorestframework { };
 
-  djangorestframework-dataclasses = callPackage ../development/python-modules/djangorestframework-dataclasses { };
+  djangorestframework-dataclasses =
+    callPackage ../development/python-modules/djangorestframework-dataclasses
+      { };
 
-  djangorestframework-camel-case = callPackage ../development/python-modules/djangorestframework-camel-case { };
+  djangorestframework-camel-case =
+    callPackage ../development/python-modules/djangorestframework-camel-case
+      { };
 
   djangorestframework-csv = callPackage ../development/python-modules/djangorestframework-csv { };
 
-  djangorestframework-guardian = callPackage ../development/python-modules/djangorestframework-guardian { };
+  djangorestframework-guardian =
+    callPackage ../development/python-modules/djangorestframework-guardian
+      { };
 
-  djangorestframework-guardian2 = callPackage ../development/python-modules/djangorestframework-guardian2 { };
+  djangorestframework-guardian2 =
+    callPackage ../development/python-modules/djangorestframework-guardian2
+      { };
 
   djangorestframework-jsonp = callPackage ../development/python-modules/djangorestframework-jsonp { };
 
-  djangorestframework-recursive = callPackage ../development/python-modules/djangorestframework-recursive { };
+  djangorestframework-recursive =
+    callPackage ../development/python-modules/djangorestframework-recursive
+      { };
 
-  djangorestframework-simplejwt = callPackage ../development/python-modules/djangorestframework-simplejwt { };
+  djangorestframework-simplejwt =
+    callPackage ../development/python-modules/djangorestframework-simplejwt
+      { };
 
   djangorestframework-stubs = callPackage ../development/python-modules/djangorestframework-stubs { };
 
@@ -3744,7 +3901,9 @@ self: super: with self; {
 
   django-types = callPackage ../development/python-modules/django-types { };
 
-  django-versatileimagefield = callPackage ../development/python-modules/django-versatileimagefield { };
+  django-versatileimagefield =
+    callPackage ../development/python-modules/django-versatileimagefield
+      { };
 
   django-vite = callPackage ../development/python-modules/django-vite { };
 
@@ -3962,7 +4121,7 @@ self: super: with self; {
 
   dropmqttapi = callPackage ../development/python-modules/dropmqttapi { };
 
-  dscribe  = callPackage ../development/python-modules/dscribe { };
+  dscribe = callPackage ../development/python-modules/dscribe { };
 
   ds-store = callPackage ../development/python-modules/ds-store { };
 
@@ -4014,35 +4173,35 @@ self: super: with self; {
 
   durationpy = callPackage ../development/python-modules/durationpy { };
 
-  durus = callPackage ../development/python-modules/durus {  };
+  durus = callPackage ../development/python-modules/durus { };
 
-  dvc = callPackage ../development/python-modules/dvc {  };
+  dvc = callPackage ../development/python-modules/dvc { };
 
-  dvc-azure = callPackage ../development/python-modules/dvc-azure {  };
+  dvc-azure = callPackage ../development/python-modules/dvc-azure { };
 
-  dvc-data = callPackage ../development/python-modules/dvc-data {  };
+  dvc-data = callPackage ../development/python-modules/dvc-data { };
 
-  dvc-gdrive = callPackage ../development/python-modules/dvc-gdrive {  };
+  dvc-gdrive = callPackage ../development/python-modules/dvc-gdrive { };
 
   dvc-gs = callPackage ../development/python-modules/dvc-gs { };
 
-  dvc-hdfs = callPackage ../development/python-modules/dvc-hdfs {  };
+  dvc-hdfs = callPackage ../development/python-modules/dvc-hdfs { };
 
-  dvc-http = callPackage ../development/python-modules/dvc-http {  };
+  dvc-http = callPackage ../development/python-modules/dvc-http { };
 
-  dvc-objects = callPackage ../development/python-modules/dvc-objects {  };
+  dvc-objects = callPackage ../development/python-modules/dvc-objects { };
 
-  dvc-render = callPackage ../development/python-modules/dvc-render {  };
+  dvc-render = callPackage ../development/python-modules/dvc-render { };
 
   dvc-s3 = callPackage ../development/python-modules/dvc-s3 { };
 
   dvc-ssh = callPackage ../development/python-modules/dvc-ssh { };
 
-  dvc-studio-client = callPackage ../development/python-modules/dvc-studio-client {  };
+  dvc-studio-client = callPackage ../development/python-modules/dvc-studio-client { };
 
-  dvc-task = callPackage ../development/python-modules/dvc-task {  };
+  dvc-task = callPackage ../development/python-modules/dvc-task { };
 
-  dvclive = callPackage ../development/python-modules/dvclive {  };
+  dvclive = callPackage ../development/python-modules/dvclive { };
 
   dwdwfsapi = callPackage ../development/python-modules/dwdwfsapi { };
 
@@ -4084,10 +4243,12 @@ self: super: with self; {
 
   ec2instanceconnectcli = callPackage ../tools/virtualization/ec2instanceconnectcli { };
 
-  eccodes = toPythonModule (pkgs.eccodes.override {
-    enablePython = true;
-    pythonPackages = self;
-  });
+  eccodes = toPythonModule (
+    pkgs.eccodes.override {
+      enablePython = true;
+      pythonPackages = self;
+    }
+  );
 
   ecdsa = callPackage ../development/python-modules/ecdsa { };
 
@@ -4099,7 +4260,7 @@ self: super: with self; {
 
   ecpy = callPackage ../development/python-modules/ecpy { };
 
-  ecs-logging =  callPackage ../development/python-modules/ecs-logging { };
+  ecs-logging = callPackage ../development/python-modules/ecs-logging { };
 
   ed25519 = callPackage ../development/python-modules/ed25519 { };
 
@@ -4209,7 +4370,7 @@ self: super: with self; {
 
   energyflow = callPackage ../development/python-modules/energyflow { };
 
-  energyzero =  callPackage ../development/python-modules/energyzero { };
+  energyzero = callPackage ../development/python-modules/energyzero { };
 
   enlighten = callPackage ../development/python-modules/enlighten { };
 
@@ -4375,10 +4536,12 @@ self: super: with self; {
 
   ewmh = callPackage ../development/python-modules/ewmh { };
 
-  example-robot-data = toPythonModule (pkgs.example-robot-data.override {
-    pythonSupport = true;
-    python3Packages = self;
-  });
+  example-robot-data = toPythonModule (
+    pkgs.example-robot-data.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   exdown = callPackage ../development/python-modules/exdown { };
 
@@ -4439,7 +4602,8 @@ self: super: with self; {
       lz4
       xz
       zlib
-      zstd;
+      zstd
+      ;
   };
 
   extras = callPackage ../development/python-modules/extras { };
@@ -4452,15 +4616,19 @@ self: super: with self; {
 
   ezyrb = callPackage ../development/python-modules/ezyrb { };
 
-  f3d = toPythonModule (pkgs.f3d.override {
-    withPythonBinding = true;
-    python3Packages = self;
-  });
+  f3d = toPythonModule (
+    pkgs.f3d.override {
+      withPythonBinding = true;
+      python3Packages = self;
+    }
+  );
 
-  f3d_egl = toPythonModule (pkgs.f3d_egl.override {
-    withPythonBinding = true;
-    python3Packages = self;
-  });
+  f3d_egl = toPythonModule (
+    pkgs.f3d_egl.override {
+      withPythonBinding = true;
+      python3Packages = self;
+    }
+  );
 
   f5-icontrol-rest = callPackage ../development/python-modules/f5-icontrol-rest { };
 
@@ -4515,7 +4683,9 @@ self: super: with self; {
 
   falconpy = callPackage ../development/python-modules/falconpy { };
 
-  faraday-agent-parameters-types = callPackage ../development/python-modules/faraday-agent-parameters-types { };
+  faraday-agent-parameters-types =
+    callPackage ../development/python-modules/faraday-agent-parameters-types
+      { };
 
   faraday-plugins = callPackage ../development/python-modules/faraday-plugins { };
 
@@ -4567,10 +4737,12 @@ self: super: with self; {
 
   fastjsonschema = callPackage ../development/python-modules/fastjsonschema { };
 
-  fastnlo-toolkit = toPythonModule (pkgs.fastnlo-toolkit.override {
-    withPython = true;
-    inherit (self) python;
-  });
+  fastnlo-toolkit = toPythonModule (
+    pkgs.fastnlo-toolkit.override {
+      withPython = true;
+      inherit (self) python;
+    }
+  );
 
   fastmri = callPackage ../development/python-modules/fastmri { };
 
@@ -4588,7 +4760,12 @@ self: super: with self; {
 
   fasttext-predict = callPackage ../development/python-modules/fasttext-predict { };
 
-  fatrop = toPythonModule (pkgs.fatrop.override { pythonSupport = true; python3Packages = self; });
+  fatrop = toPythonModule (
+    pkgs.fatrop.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   faust-cchardet = callPackage ../development/python-modules/faust-cchardet { };
 
@@ -4932,12 +5109,14 @@ self: super: with self; {
 
   fontfeatures = callPackage ../development/python-modules/fontfeatures { };
 
-  fontforge = disabledIf
-    (pythonOlder "3.10")
-    (toPythonModule (pkgs.fontforge.override {
-      withPython = true;
-      python3 = python;
-    }));
+  fontforge = disabledIf (pythonOlder "3.10") (
+    toPythonModule (
+      pkgs.fontforge.override {
+        withPython = true;
+        python3 = python;
+      }
+    )
+  );
 
   fontmath = callPackage ../development/python-modules/fontmath { };
 
@@ -4993,7 +5172,9 @@ self: super: with self; {
 
   formulaic = callPackage ../development/python-modules/formulaic { };
 
-  foundationdb73 = callPackage ../servers/foundationdb/python.nix { foundationdb = pkgs.foundationdb73; };
+  foundationdb73 = callPackage ../servers/foundationdb/python.nix {
+    foundationdb = pkgs.foundationdb73;
+  };
 
   fountains = callPackage ../development/python-modules/fountains { };
 
@@ -5107,10 +5288,12 @@ self: super: with self; {
 
   g2pkk = callPackage ../development/python-modules/g2pkk { };
 
-  galario = toPythonModule (pkgs.galario.override {
-    enablePython = true;
-    pythonPackages = self;
-  });
+  galario = toPythonModule (
+    pkgs.galario.override {
+      enablePython = true;
+      pythonPackages = self;
+    }
+  );
 
   galois = callPackage ../development/python-modules/galois { };
 
@@ -5160,19 +5343,23 @@ self: super: with self; {
 
   gdb-pt-dump = callPackage ../development/python-modules/gdb-pt-dump { };
 
-  gdcm = toPythonModule (pkgs.gdcm.override {
-    inherit (self) python;
-    enablePython = true;
-  });
+  gdcm = toPythonModule (
+    pkgs.gdcm.override {
+      inherit (self) python;
+      enablePython = true;
+    }
+  );
 
   gdown = callPackage ../development/python-modules/gdown { };
 
   ge25519 = callPackage ../development/python-modules/ge25519 { };
 
-  geant4 = toPythonModule (pkgs.geant4.override {
-    enablePython = true;
-    python3 = python;
-  });
+  geant4 = toPythonModule (
+    pkgs.geant4.override {
+      enablePython = true;
+      python3 = python;
+    }
+  );
 
   geeknote = callPackage ../development/python-modules/geeknote { };
 
@@ -5186,10 +5373,12 @@ self: super: with self; {
 
   gemfileparser2 = callPackage ../development/python-modules/gemfileparser2 { };
 
-  gemmi = toPythonModule (pkgs.gemmi.override {
-    enablePython = true;
-    python3Packages = self;
-  });
+  gemmi = toPythonModule (
+    pkgs.gemmi.override {
+      enablePython = true;
+      python3Packages = self;
+    }
+  );
 
   genanki = callPackage ../development/python-modules/genanki { };
 
@@ -5247,7 +5436,7 @@ self: super: with self; {
 
   geopandas = callPackage ../development/python-modules/geopandas { };
 
-  geoparquet = callPackage  ../development/python-modules/geoparquet { };
+  geoparquet = callPackage ../development/python-modules/geoparquet { };
 
   geopy = callPackage ../development/python-modules/geopy { };
 
@@ -5255,21 +5444,33 @@ self: super: with self; {
 
   georss-generic-client = callPackage ../development/python-modules/georss-generic-client { };
 
-  georss-ign-sismologia-client = callPackage ../development/python-modules/georss-ign-sismologia-client { };
+  georss-ign-sismologia-client =
+    callPackage ../development/python-modules/georss-ign-sismologia-client
+      { };
 
-  georss-ingv-centro-nazionale-terremoti-client = callPackage ../development/python-modules/georss-ingv-centro-nazionale-terremoti-client { };
+  georss-ingv-centro-nazionale-terremoti-client =
+    callPackage ../development/python-modules/georss-ingv-centro-nazionale-terremoti-client
+      { };
 
-  georss-nrcan-earthquakes-client = callPackage ../development/python-modules/georss-nrcan-earthquakes-client { };
+  georss-nrcan-earthquakes-client =
+    callPackage ../development/python-modules/georss-nrcan-earthquakes-client
+      { };
 
-  georss-qld-bushfire-alert-client = callPackage ../development/python-modules/georss-qld-bushfire-alert-client { };
+  georss-qld-bushfire-alert-client =
+    callPackage ../development/python-modules/georss-qld-bushfire-alert-client
+      { };
 
-  georss-tfs-incidents-client = callPackage ../development/python-modules/georss-tfs-incidents-client { };
+  georss-tfs-incidents-client =
+    callPackage ../development/python-modules/georss-tfs-incidents-client
+      { };
 
   georss-wa-dfes-client = callPackage ../development/python-modules/georss-wa-dfes-client { };
 
   gepetto-gui = toPythonModule (gepetto-viewer.withPlugins [ gepetto-viewer-corba ]);
 
-  gepetto-viewer-corba = toPythonModule (pkgs.gepetto-viewer-corba.override { python3Packages = self; });
+  gepetto-viewer-corba = toPythonModule (
+    pkgs.gepetto-viewer-corba.override { python3Packages = self; }
+  );
 
   gepetto-viewer = toPythonModule (pkgs.gepetto-viewer.override { python3Packages = self; });
 
@@ -5331,8 +5532,7 @@ self: super: with self; {
 
   gistyc = callPackage ../development/python-modules/gistyc { };
 
-  git-annex-adapter =
-    callPackage ../development/python-modules/git-annex-adapter { };
+  git-annex-adapter = callPackage ../development/python-modules/git-annex-adapter { };
 
   git-filter-repo = callPackage ../development/python-modules/git-filter-repo { };
 
@@ -5366,9 +5566,9 @@ self: super: with self; {
 
   git-versioner = callPackage ../development/python-modules/git-versioner { };
 
-  glad =  callPackage ../development/python-modules/glad { };
+  glad = callPackage ../development/python-modules/glad { };
 
-  glad2 =  callPackage ../development/python-modules/glad2 { };
+  glad2 = callPackage ../development/python-modules/glad2 { };
 
   glances-api = callPackage ../development/python-modules/glances-api { };
 
@@ -5394,10 +5594,12 @@ self: super: with self; {
 
   gmpy = callPackage ../development/python-modules/gmpy { };
 
-  gmsh = toPythonModule (pkgs.gmsh.override {
-    inherit (self) python;
-    enablePython = true;
-  });
+  gmsh = toPythonModule (
+    pkgs.gmsh.override {
+      inherit (self) python;
+      enablePython = true;
+    }
+  );
 
   gmqtt = callPackage ../development/python-modules/gmqtt { };
 
@@ -5421,7 +5623,9 @@ self: super: with self; {
 
   google = callPackage ../development/python-modules/google { };
 
-  google-ai-generativelanguage = callPackage ../development/python-modules/google-ai-generativelanguage { };
+  google-ai-generativelanguage =
+    callPackage ../development/python-modules/google-ai-generativelanguage
+      { };
 
   google-api-core = callPackage ../development/python-modules/google-api-core { };
 
@@ -5435,11 +5639,17 @@ self: super: with self; {
 
   google-auth-oauthlib = callPackage ../development/python-modules/google-auth-oauthlib { };
 
-  google-cloud-access-context-manager = callPackage ../development/python-modules/google-cloud-access-context-manager { };
+  google-cloud-access-context-manager =
+    callPackage ../development/python-modules/google-cloud-access-context-manager
+      { };
 
-  google-cloud-appengine-logging = callPackage ../development/python-modules/google-cloud-appengine-logging { };
+  google-cloud-appengine-logging =
+    callPackage ../development/python-modules/google-cloud-appengine-logging
+      { };
 
-  google-cloud-artifact-registry = callPackage ../development/python-modules/google-cloud-artifact-registry { };
+  google-cloud-artifact-registry =
+    callPackage ../development/python-modules/google-cloud-artifact-registry
+      { };
 
   google-cloud-asset = callPackage ../development/python-modules/google-cloud-asset { };
 
@@ -5449,11 +5659,17 @@ self: super: with self; {
 
   google-cloud-bigquery = callPackage ../development/python-modules/google-cloud-bigquery { };
 
-  google-cloud-bigquery-datatransfer = callPackage ../development/python-modules/google-cloud-bigquery-datatransfer { };
+  google-cloud-bigquery-datatransfer =
+    callPackage ../development/python-modules/google-cloud-bigquery-datatransfer
+      { };
 
-  google-cloud-bigquery-logging = callPackage ../development/python-modules/google-cloud-bigquery-logging { };
+  google-cloud-bigquery-logging =
+    callPackage ../development/python-modules/google-cloud-bigquery-logging
+      { };
 
-  google-cloud-bigquery-storage = callPackage ../development/python-modules/google-cloud-bigquery-storage { };
+  google-cloud-bigquery-storage =
+    callPackage ../development/python-modules/google-cloud-bigquery-storage
+      { };
 
   google-cloud-bigtable = callPackage ../development/python-modules/google-cloud-bigtable { };
 
@@ -5473,7 +5689,9 @@ self: super: with self; {
 
   google-cloud-dns = callPackage ../development/python-modules/google-cloud-dns { };
 
-  google-cloud-error-reporting = callPackage ../development/python-modules/google-cloud-error-reporting { };
+  google-cloud-error-reporting =
+    callPackage ../development/python-modules/google-cloud-error-reporting
+      { };
 
   google-cloud-firestore = callPackage ../development/python-modules/google-cloud-firestore { };
 
@@ -5493,7 +5711,9 @@ self: super: with self; {
 
   google-cloud-netapp = callPackage ../development/python-modules/google-cloud-netapp { };
 
-  google-cloud-network-connectivity = callPackage ../development/python-modules/google-cloud-network-connectivity { };
+  google-cloud-network-connectivity =
+    callPackage ../development/python-modules/google-cloud-network-connectivity
+      { };
 
   google-cloud-org-policy = callPackage ../development/python-modules/google-cloud-org-policy { };
 
@@ -5503,13 +5723,21 @@ self: super: with self; {
 
   google-cloud-redis = callPackage ../development/python-modules/google-cloud-redis { };
 
-  google-cloud-resource-manager = callPackage ../development/python-modules/google-cloud-resource-manager { };
+  google-cloud-resource-manager =
+    callPackage ../development/python-modules/google-cloud-resource-manager
+      { };
 
-  google-cloud-runtimeconfig = callPackage ../development/python-modules/google-cloud-runtimeconfig { };
+  google-cloud-runtimeconfig =
+    callPackage ../development/python-modules/google-cloud-runtimeconfig
+      { };
 
-  google-cloud-secret-manager = callPackage ../development/python-modules/google-cloud-secret-manager { };
+  google-cloud-secret-manager =
+    callPackage ../development/python-modules/google-cloud-secret-manager
+      { };
 
-  google-cloud-securitycenter = callPackage ../development/python-modules/google-cloud-securitycenter { };
+  google-cloud-securitycenter =
+    callPackage ../development/python-modules/google-cloud-securitycenter
+      { };
 
   google-cloud-shell = callPackage ../development/python-modules/google-cloud-shell { };
 
@@ -5529,7 +5757,9 @@ self: super: with self; {
 
   google-cloud-translate = callPackage ../development/python-modules/google-cloud-translate { };
 
-  google-cloud-videointelligence = callPackage ../development/python-modules/google-cloud-videointelligence { };
+  google-cloud-videointelligence =
+    callPackage ../development/python-modules/google-cloud-videointelligence
+      { };
 
   google-cloud-vision = callPackage ../development/python-modules/google-cloud-vision { };
 
@@ -5537,7 +5767,9 @@ self: super: with self; {
 
   google-cloud-webrisk = callPackage ../development/python-modules/google-cloud-webrisk { };
 
-  google-cloud-websecurityscanner = callPackage ../development/python-modules/google-cloud-websecurityscanner { };
+  google-cloud-websecurityscanner =
+    callPackage ../development/python-modules/google-cloud-websecurityscanner
+      { };
 
   google-cloud-workflows = callPackage ../development/python-modules/google-cloud-workflows { };
 
@@ -5657,7 +5889,7 @@ self: super: with self; {
 
   graphlib-backport = callPackage ../development/python-modules/graphlib-backport { };
 
-  graphqlclient= callPackage ../development/python-modules/graphqlclient { };
+  graphqlclient = callPackage ../development/python-modules/graphqlclient { };
 
   graphql-core = callPackage ../development/python-modules/graphql-core { };
 
@@ -5665,7 +5897,9 @@ self: super: with self; {
 
   graphql-server-core = callPackage ../development/python-modules/graphql-server-core { };
 
-  graphql-subscription-manager = callPackage ../development/python-modules/graphql-subscription-manager { };
+  graphql-subscription-manager =
+    callPackage ../development/python-modules/graphql-subscription-manager
+      { };
 
   graphrag = callPackage ../development/python-modules/graphrag { };
 
@@ -5852,13 +6086,18 @@ self: super: with self; {
 
   ha-mqtt-discoverable = callPackage ../development/python-modules/ha-mqtt-discoverable { };
 
-  ha-philipsjs = callPackage ../development/python-modules/ha-philipsjs{ };
+  ha-philipsjs = callPackage ../development/python-modules/ha-philipsjs { };
 
   hahomematic = callPackage ../development/python-modules/hahomematic { };
 
   hakuin = callPackage ../development/python-modules/hakuin { };
 
-  halide = toPythonModule (pkgs.halide.override { pythonSupport = true; python3Packages = self; }).lib;
+  halide =
+    toPythonModule
+      (pkgs.halide.override {
+        pythonSupport = true;
+        python3Packages = self;
+      }).lib;
 
   halo = callPackage ../development/python-modules/halo { };
 
@@ -5936,9 +6175,11 @@ self: super: with self; {
 
   helper = callPackage ../development/python-modules/helper { };
 
-  hepmc3 = toPythonModule (pkgs.hepmc3.override {
-    inherit python;
-  });
+  hepmc3 = toPythonModule (
+    pkgs.hepmc3.override {
+      inherit python;
+    }
+  );
 
   hepunits = callPackage ../development/python-modules/hepunits { };
 
@@ -6034,9 +6275,13 @@ self: super: with self; {
 
   home-assistant-bluetooth = callPackage ../development/python-modules/home-assistant-bluetooth { };
 
-  home-assistant-chip-wheels = toPythonModule (callPackage ../development/python-modules/home-assistant-chip-wheels { });
+  home-assistant-chip-wheels = toPythonModule (
+    callPackage ../development/python-modules/home-assistant-chip-wheels { }
+  );
 
-  home-assistant-chip-clusters = callPackage ../development/python-modules/home-assistant-chip-clusters { };
+  home-assistant-chip-clusters =
+    callPackage ../development/python-modules/home-assistant-chip-clusters
+      { };
 
   home-assistant-chip-core = callPackage ../development/python-modules/home-assistant-chip-core { };
 
@@ -6086,6 +6331,8 @@ self: super: with self; {
 
   htmldate = callPackage ../development/python-modules/htmldate { };
 
+  htmldocx = callPackage ../development/python-modules/htmldocx { };
+
   htmlgen = callPackage ../development/python-modules/htmlgen { };
 
   htmllistparse = callPackage ../development/python-modules/htmllistparse { };
@@ -6268,9 +6515,11 @@ self: super: with self; {
 
   idasen-ha = callPackage ../development/python-modules/idasen-ha { };
 
-  icoextract = toPythonModule (pkgs.icoextract.override {
-    python3Packages = self;
-  });
+  icoextract = toPythonModule (
+    pkgs.icoextract.override {
+      python3Packages = self;
+    }
+  );
 
   icontract = callPackage ../development/python-modules/icontract { };
 
@@ -6373,7 +6622,12 @@ self: super: with self; {
   importmagic = callPackage ../development/python-modules/importmagic { };
 
   imread = callPackage ../development/python-modules/imread {
-    inherit (pkgs) libjpeg libpng libtiff libwebp;
+    inherit (pkgs)
+      libjpeg
+      libpng
+      libtiff
+      libwebp
+      ;
   };
 
   imutils = callPackage ../development/python-modules/imutils { };
@@ -6448,7 +6702,9 @@ self: super: with self; {
 
   installer = callPackage ../development/python-modules/installer { };
 
-  insteon-frontend-home-assistant = callPackage ../development/python-modules/insteon-frontend-home-assistant { };
+  insteon-frontend-home-assistant =
+    callPackage ../development/python-modules/insteon-frontend-home-assistant
+      { };
 
   instructor = callPackage ../development/python-modules/instructor { };
 
@@ -6598,12 +6854,13 @@ self: super: with self; {
 
   itanium-demangler = callPackage ../development/python-modules/itanium-demangler { };
 
-  itk = toPythonModule (pkgs.itk.override {
-    inherit python numpy;
-    enablePython = true;
-    enableRtk = false;
-  });
-
+  itk = toPythonModule (
+    pkgs.itk.override {
+      inherit python numpy;
+      enablePython = true;
+      enableRtk = false;
+    }
+  );
 
   item-synchronizer = callPackage ../development/python-modules/item-synchronizer { };
 
@@ -6909,11 +7166,15 @@ self: super: with self; {
 
   jupyter-events = callPackage ../development/python-modules/jupyter-events { };
 
-  jupyter-highlight-selected-word = callPackage ../development/python-modules/jupyter-highlight-selected-word { };
+  jupyter-highlight-selected-word =
+    callPackage ../development/python-modules/jupyter-highlight-selected-word
+      { };
 
   jupyter-lsp = callPackage ../development/python-modules/jupyter-lsp { };
 
-  jupyter-nbextensions-configurator = callPackage ../development/python-modules/jupyter-nbextensions-configurator { };
+  jupyter-nbextensions-configurator =
+    callPackage ../development/python-modules/jupyter-nbextensions-configurator
+      { };
 
   jupyter-server = callPackage ../development/python-modules/jupyter-server { };
 
@@ -6929,11 +7190,15 @@ self: super: with self; {
 
   jupyterhub = callPackage ../development/python-modules/jupyterhub { };
 
-  jupyterhub-ldapauthenticator = callPackage ../development/python-modules/jupyterhub-ldapauthenticator { };
+  jupyterhub-ldapauthenticator =
+    callPackage ../development/python-modules/jupyterhub-ldapauthenticator
+      { };
 
   jupyterhub-systemdspawner = callPackage ../development/python-modules/jupyterhub-systemdspawner { };
 
-  jupyterhub-tmpauthenticator = callPackage ../development/python-modules/jupyterhub-tmpauthenticator { };
+  jupyterhub-tmpauthenticator =
+    callPackage ../development/python-modules/jupyterhub-tmpauthenticator
+      { };
 
   jupyterlab = callPackage ../development/python-modules/jupyterlab { };
 
@@ -7004,7 +7269,7 @@ self: super: with self; {
 
   kaleido = callPackage ../development/python-modules/kaleido { };
 
-  kalshi-python = callPackage ../development/python-modules/kalshi-python {};
+  kalshi-python = callPackage ../development/python-modules/kalshi-python { };
 
   kanidm = callPackage ../development/python-modules/kanidm { };
 
@@ -7066,7 +7331,9 @@ self: super: with self; {
 
   keyrings-cryptfile = callPackage ../development/python-modules/keyrings-cryptfile { };
 
-  keyrings-google-artifactregistry-auth = callPackage ../development/python-modules/keyrings-google-artifactregistry-auth { };
+  keyrings-google-artifactregistry-auth =
+    callPackage ../development/python-modules/keyrings-google-artifactregistry-auth
+      { };
 
   keyrings-alt = callPackage ../development/python-modules/keyrings-alt { };
 
@@ -7080,11 +7347,13 @@ self: super: with self; {
     inherit (pkgs) keyutils;
   };
 
-  khanaa = callPackage ../development/python-modules/khanaa {};
+  khanaa = callPackage ../development/python-modules/khanaa { };
 
-  kicad = toPythonModule (pkgs.kicad.override {
-    python3 = python;
-  }).src;
+  kicad =
+    toPythonModule
+      (pkgs.kicad.override {
+        python3 = python;
+      }).src;
 
   kinparse = callPackage ../development/python-modules/kinparse { };
 
@@ -7110,10 +7379,12 @@ self: super: with self; {
 
   kml2geojson = callPackage ../development/python-modules/kml2geojson { };
 
-  kmsxx = toPythonModule (pkgs.kmsxx.override {
-    withPython = true;
-    python3Packages = self;
-  });
+  kmsxx = toPythonModule (
+    pkgs.kmsxx.override {
+      withPython = true;
+      python3Packages = self;
+    }
+  );
 
   knack = callPackage ../development/python-modules/knack { };
 
@@ -7179,7 +7450,9 @@ self: super: with self; {
 
   langchain-aws = callPackage ../development/python-modules/langchain-aws { };
 
-  langchain-azure-dynamic-sessions = callPackage ../development/python-modules/langchain-azure-dynamic-sessions { };
+  langchain-azure-dynamic-sessions =
+    callPackage ../development/python-modules/langchain-azure-dynamic-sessions
+      { };
 
   langchain-chroma = callPackage ../development/python-modules/langchain-chroma { };
 
@@ -7211,11 +7484,17 @@ self: super: with self; {
 
   langgraph-checkpoint = callPackage ../development/python-modules/langgraph-checkpoint { };
 
-  langgraph-checkpoint-postgres = callPackage ../development/python-modules/langgraph-checkpoint-postgres { };
+  langgraph-checkpoint-postgres =
+    callPackage ../development/python-modules/langgraph-checkpoint-postgres
+      { };
 
-  langgraph-checkpoint-duckdb = callPackage ../development/python-modules/langgraph-checkpoint-duckdb { };
+  langgraph-checkpoint-duckdb =
+    callPackage ../development/python-modules/langgraph-checkpoint-duckdb
+      { };
 
-  langgraph-checkpoint-sqlite = callPackage ../development/python-modules/langgraph-checkpoint-sqlite { };
+  langgraph-checkpoint-sqlite =
+    callPackage ../development/python-modules/langgraph-checkpoint-sqlite
+      { };
 
   langgraph-cli = callPackage ../development/python-modules/langgraph-cli { };
 
@@ -7306,10 +7585,13 @@ self: super: with self; {
 
   led-ble = callPackage ../development/python-modules/led-ble { };
 
-  ledger = (toPythonModule (pkgs.ledger.override {
-    usePython = true;
-    python3 = python;
-  })).py;
+  ledger =
+    (toPythonModule (
+      pkgs.ledger.override {
+        usePython = true;
+        python3 = python;
+      }
+    )).py;
 
   ledger-agent = callPackage ../development/python-modules/ledger-agent { };
 
@@ -7341,9 +7623,11 @@ self: super: with self; {
 
   lexilang = callPackage ../development/python-modules/lexilang { };
 
-  lhapdf = toPythonModule (pkgs.lhapdf.override {
-    inherit python;
-  });
+  lhapdf = toPythonModule (
+    pkgs.lhapdf.override {
+      inherit python;
+    }
+  );
 
   lib4package = callPackage ../development/python-modules/lib4package { };
 
@@ -7373,7 +7657,14 @@ self: super: with self; {
 
   libcomps = lib.pipe pkgs.libcomps [
     toPythonModule
-    (p: p.overrideAttrs (super: { meta = super.meta // { outputsToInstall = [ "py" ]; }; }))
+    (
+      p:
+      p.overrideAttrs (super: {
+        meta = super.meta // {
+          outputsToInstall = [ "py" ];
+        };
+      })
+    )
     (p: p.override { inherit python; })
     (p: p.py)
   ];
@@ -7382,21 +7673,32 @@ self: super: with self; {
 
   libdnf = lib.pipe pkgs.libdnf [
     toPythonModule
-    (p: p.overrideAttrs (super: { meta = super.meta // { outputsToInstall = [ "py" ]; }; }))
+    (
+      p:
+      p.overrideAttrs (super: {
+        meta = super.meta // {
+          outputsToInstall = [ "py" ];
+        };
+      })
+    )
     (p: p.override { inherit python; })
     (p: p.py)
   ];
 
   libevdev = callPackage ../development/python-modules/libevdev { };
 
-  libfdt = toPythonModule (pkgs.dtc.override {
-    inherit python;
-    pythonSupport = true;
-  });
+  libfdt = toPythonModule (
+    pkgs.dtc.override {
+      inherit python;
+      pythonSupport = true;
+    }
+  );
 
-  libfive = toPythonModule (pkgs.libfive.override {
-    inherit python;
-  });
+  libfive = toPythonModule (
+    pkgs.libfive.override {
+      inherit python;
+    }
+  );
 
   libgpiod = callPackage ../development/python-modules/libgpiod {
     inherit (pkgs) libgpiod;
@@ -7404,10 +7706,13 @@ self: super: with self; {
 
   libgravatar = callPackage ../development/python-modules/libgravatar { };
 
-  libiio = (toPythonModule (pkgs.libiio.override {
-    pythonSupport = true;
-    inherit python;
-  })).python;
+  libiio =
+    (toPythonModule (
+      pkgs.libiio.override {
+        pythonSupport = true;
+        inherit python;
+      }
+    )).python;
 
   libipld = callPackage ../development/python-modules/libipld { };
 
@@ -7425,13 +7730,15 @@ self: super: with self; {
 
   libmodulemd = lib.pipe pkgs.libmodulemd [
     toPythonModule
-    (p:
+    (
+      p:
       p.overrideAttrs (super: {
         meta = super.meta // {
           outputsToInstall = [ "py" ]; # The package always builds python3 bindings
           broken = (super.meta.broken or false) || !isPy3k;
         };
-      }))
+      })
+    )
     (p: p.override { python3 = python; })
     (p: p.py)
   ];
@@ -7442,10 +7749,12 @@ self: super: with self; {
     inherit (pkgs) libsodium;
   };
 
-  libnbd = toPythonModule (pkgs.libnbd.override {
-    buildPythonBindings = true;
-    python3 = python;
-  });
+  libnbd = toPythonModule (
+    pkgs.libnbd.override {
+      buildPythonBindings = true;
+      python3 = python;
+    }
+  );
 
   libpcap = callPackage ../development/python-modules/libpcap {
     pkgsLibpcap = pkgs.libpcap; # Needs the C library
@@ -7461,19 +7770,41 @@ self: super: with self; {
 
   libpwquality = lib.pipe pkgs.libpwquality [
     toPythonModule
-    (p: p.overrideAttrs (super: { meta = super.meta // { outputsToInstall = [ "py" ]; }; }))
-    (p: p.override { enablePython = true; inherit python; })
+    (
+      p:
+      p.overrideAttrs (super: {
+        meta = super.meta // {
+          outputsToInstall = [ "py" ];
+        };
+      })
+    )
+    (
+      p:
+      p.override {
+        enablePython = true;
+        inherit python;
+      }
+    )
     (p: p.py)
   ];
 
-  libredwg = toPythonModule (pkgs.libredwg.override {
-    enablePython = true;
-    inherit (self) python libxml2;
-  });
+  libredwg = toPythonModule (
+    pkgs.libredwg.override {
+      enablePython = true;
+      inherit (self) python libxml2;
+    }
+  );
 
   librepo = lib.pipe pkgs.librepo [
     toPythonModule
-    (p: p.overrideAttrs (super: { meta = super.meta // { outputsToInstall = [ "py" ]; }; }))
+    (
+      p:
+      p.overrideAttrs (super: {
+        meta = super.meta // {
+          outputsToInstall = [ "py" ];
+        };
+      })
+    )
     (p: p.override { inherit python; })
     (p: p.py)
   ];
@@ -7492,10 +7823,12 @@ self: super: with self; {
 
   libsavitar = callPackage ../development/python-modules/libsavitar { };
 
-  libsbml = toPythonModule (pkgs.libsbml.override {
-    withPython = true;
-    inherit (self) python;
-  });
+  libsbml = toPythonModule (
+    pkgs.libsbml.override {
+      withPython = true;
+      inherit (self) python;
+    }
+  );
 
   libsixel = callPackage ../development/python-modules/libsixel {
     inherit (pkgs) libsixel;
@@ -7503,19 +7836,23 @@ self: super: with self; {
 
   libselinux = lib.pipe pkgs.libselinux [
     toPythonModule
-    (p:
+    (
+      p:
       p.overrideAttrs (super: {
         meta = super.meta // {
           outputsToInstall = [ "py" ];
           broken = super.meta.broken or isPy27;
         };
-      }))
-    (p:
+      })
+    )
+    (
+      p:
       p.override {
         enablePython = true;
         python3 = python;
         python3Packages = pythonPackages;
-      })
+      }
+    )
     (p: p.py)
   ];
 
@@ -7525,7 +7862,8 @@ self: super: with self; {
 
   libtmux = callPackage ../development/python-modules/libtmux { };
 
-  libtorrent-rasterbar = (toPythonModule (pkgs.libtorrent-rasterbar.override { python3 = python; })).python;
+  libtorrent-rasterbar =
+    (toPythonModule (pkgs.libtorrent-rasterbar.override { python3 = python; })).python;
 
   libusb1 = callPackage ../development/python-modules/libusb1 {
     inherit (pkgs) libusb1;
@@ -7545,23 +7883,32 @@ self: super: with self; {
     inherit (pkgs) libvirt;
   };
 
-  libxml2 = (toPythonModule (pkgs.libxml2.override {
-    pythonSupport = true;
-    inherit python;
-  })).py;
+  libxml2 =
+    (toPythonModule (
+      pkgs.libxml2.override {
+        pythonSupport = true;
+        inherit python;
+      }
+    )).py;
 
-  libxslt = (toPythonModule (pkgs.libxslt.override {
-    pythonSupport = true;
-    inherit (self) python libxml2;
-  })).py;
+  libxslt =
+    (toPythonModule (
+      pkgs.libxslt.override {
+        pythonSupport = true;
+        inherit (self) python libxml2;
+      }
+    )).py;
 
   liccheck = callPackage ../development/python-modules/liccheck { };
 
   license-expression = callPackage ../development/python-modules/license-expression { };
 
-  lief = (toPythonModule (pkgs.lief.override {
-    inherit python;
-  })).py;
+  lief =
+    (toPythonModule (
+      pkgs.lief.override {
+        inherit python;
+      }
+    )).py;
 
   life360 = callPackage ../development/python-modules/life360 { };
 
@@ -7571,7 +7918,7 @@ self: super: with self; {
 
   lightify = callPackage ../development/python-modules/lightify { };
 
-  lightning-utilities  = callPackage ../development/python-modules/lightning-utilities { };
+  lightning-utilities = callPackage ../development/python-modules/lightning-utilities { };
 
   lightparam = callPackage ../development/python-modules/lightparam { };
 
@@ -7583,7 +7930,7 @@ self: super: with self; {
 
   lime = callPackage ../development/python-modules/lime { };
 
-  limiter= callPackage ../development/python-modules/limiter { };
+  limiter = callPackage ../development/python-modules/limiter { };
 
   limitlessled = callPackage ../development/python-modules/limitlessled { };
 
@@ -7631,9 +7978,11 @@ self: super: with self; {
 
   liquidctl = callPackage ../development/python-modules/liquidctl { };
 
-  lirc = toPythonModule (pkgs.lirc.override {
-    python3 = python;
-  });
+  lirc = toPythonModule (
+    pkgs.lirc.override {
+      python3 = python;
+    }
+  );
 
   lit = callPackage ../development/python-modules/lit { };
 
@@ -7667,23 +8016,41 @@ self: super: with self; {
 
   llama-index-core = callPackage ../development/python-modules/llama-index-core { };
 
-  llama-index-embeddings-gemini = callPackage ../development/python-modules/llama-index-embeddings-gemini { };
+  llama-index-embeddings-gemini =
+    callPackage ../development/python-modules/llama-index-embeddings-gemini
+      { };
 
-  llama-index-embeddings-google = callPackage ../development/python-modules/llama-index-embeddings-google { };
+  llama-index-embeddings-google =
+    callPackage ../development/python-modules/llama-index-embeddings-google
+      { };
 
-  llama-index-embeddings-huggingface = callPackage ../development/python-modules/llama-index-embeddings-huggingface { };
+  llama-index-embeddings-huggingface =
+    callPackage ../development/python-modules/llama-index-embeddings-huggingface
+      { };
 
-  llama-index-embeddings-ollama = callPackage ../development/python-modules/llama-index-embeddings-ollama { };
+  llama-index-embeddings-ollama =
+    callPackage ../development/python-modules/llama-index-embeddings-ollama
+      { };
 
-  llama-index-embeddings-openai = callPackage ../development/python-modules/llama-index-embeddings-openai { };
+  llama-index-embeddings-openai =
+    callPackage ../development/python-modules/llama-index-embeddings-openai
+      { };
 
-  llama-index-graph-stores-nebula = callPackage ../development/python-modules/llama-index-graph-stores-nebula { };
+  llama-index-graph-stores-nebula =
+    callPackage ../development/python-modules/llama-index-graph-stores-nebula
+      { };
 
-  llama-index-graph-stores-neo4j = callPackage ../development/python-modules/llama-index-graph-stores-neo4j { };
+  llama-index-graph-stores-neo4j =
+    callPackage ../development/python-modules/llama-index-graph-stores-neo4j
+      { };
 
-  llama-index-graph-stores-neptune = callPackage ../development/python-modules/llama-index-graph-stores-neptune { };
+  llama-index-graph-stores-neptune =
+    callPackage ../development/python-modules/llama-index-graph-stores-neptune
+      { };
 
-  llama-index-indices-managed-llama-cloud = callPackage ../development/python-modules/llama-index-indices-managed-llama-cloud { };
+  llama-index-indices-managed-llama-cloud =
+    callPackage ../development/python-modules/llama-index-indices-managed-llama-cloud
+      { };
 
   llama-index-legacy = callPackage ../development/python-modules/llama-index-legacy { };
 
@@ -7691,37 +8058,61 @@ self: super: with self; {
 
   llama-index-llms-openai = callPackage ../development/python-modules/llama-index-llms-openai { };
 
-  llama-index-llms-openai-like = callPackage ../development/python-modules/llama-index-llms-openai-like { };
+  llama-index-llms-openai-like =
+    callPackage ../development/python-modules/llama-index-llms-openai-like
+      { };
 
-  llama-index-multi-modal-llms-openai = callPackage ../development/python-modules/llama-index-multi-modal-llms-openai { };
+  llama-index-multi-modal-llms-openai =
+    callPackage ../development/python-modules/llama-index-multi-modal-llms-openai
+      { };
 
-  llama-index-program-openai = callPackage ../development/python-modules/llama-index-program-openai { };
+  llama-index-program-openai =
+    callPackage ../development/python-modules/llama-index-program-openai
+      { };
 
-  llama-index-question-gen-openai = callPackage ../development/python-modules/llama-index-question-gen-openai { };
+  llama-index-question-gen-openai =
+    callPackage ../development/python-modules/llama-index-question-gen-openai
+      { };
 
-  llama-index-readers-database = callPackage ../development/python-modules/llama-index-readers-database { };
+  llama-index-readers-database =
+    callPackage ../development/python-modules/llama-index-readers-database
+      { };
 
   llama-index-readers-file = callPackage ../development/python-modules/llama-index-readers-file { };
 
   llama-index-readers-json = callPackage ../development/python-modules/llama-index-readers-json { };
 
-  llama-index-readers-llama-parse = callPackage ../development/python-modules/llama-index-readers-llama-parse { };
+  llama-index-readers-llama-parse =
+    callPackage ../development/python-modules/llama-index-readers-llama-parse
+      { };
 
   llama-index-readers-s3 = callPackage ../development/python-modules/llama-index-readers-s3 { };
 
-  llama-index-readers-twitter = callPackage ../development/python-modules/llama-index-readers-twitter { };
+  llama-index-readers-twitter =
+    callPackage ../development/python-modules/llama-index-readers-twitter
+      { };
 
   llama-index-readers-txtai = callPackage ../development/python-modules/llama-index-readers-txtai { };
 
-  llama-index-readers-weather = callPackage ../development/python-modules/llama-index-readers-weather { };
+  llama-index-readers-weather =
+    callPackage ../development/python-modules/llama-index-readers-weather
+      { };
 
-  llama-index-vector-stores-chroma = callPackage ../development/python-modules/llama-index-vector-stores-chroma { };
+  llama-index-vector-stores-chroma =
+    callPackage ../development/python-modules/llama-index-vector-stores-chroma
+      { };
 
-  llama-index-vector-stores-google = callPackage ../development/python-modules/llama-index-vector-stores-google { };
+  llama-index-vector-stores-google =
+    callPackage ../development/python-modules/llama-index-vector-stores-google
+      { };
 
-  llama-index-vector-stores-postgres = callPackage ../development/python-modules/llama-index-vector-stores-postgres { };
+  llama-index-vector-stores-postgres =
+    callPackage ../development/python-modules/llama-index-vector-stores-postgres
+      { };
 
-  llama-index-vector-stores-qdrant = callPackage ../development/python-modules/llama-index-vector-stores-qdrant { };
+  llama-index-vector-stores-qdrant =
+    callPackage ../development/python-modules/llama-index-vector-stores-qdrant
+      { };
 
   llama-parse = callPackage ../development/python-modules/llama-parse { };
 
@@ -7876,7 +8267,7 @@ self: super: with self; {
 
   lupupy = callPackage ../development/python-modules/lupupy { };
 
-  lxmf= callPackage ../development/python-modules/lxmf { };
+  lxmf = callPackage ../development/python-modules/lxmf { };
 
   lxml = callPackage ../development/python-modules/lxml {
     inherit (pkgs) libxml2 libxslt zlib;
@@ -7904,7 +8295,7 @@ self: super: with self; {
 
   mac-vendor-lookup = callPackage ../development/python-modules/mac-vendor-lookup { };
 
-  macaddress = callPackage ../development/python-modules/macaddress{ };
+  macaddress = callPackage ../development/python-modules/macaddress { };
 
   macfsevents = callPackage ../development/python-modules/macfsevents {
     inherit (pkgs.darwin.apple_sdk.frameworks) CoreFoundation CoreServices;
@@ -7926,9 +8317,13 @@ self: super: with self; {
 
   magic-wormhole = callPackage ../development/python-modules/magic-wormhole { };
 
-  magic-wormhole-mailbox-server = callPackage ../development/python-modules/magic-wormhole-mailbox-server { };
+  magic-wormhole-mailbox-server =
+    callPackage ../development/python-modules/magic-wormhole-mailbox-server
+      { };
 
-  magic-wormhole-transit-relay = callPackage ../development/python-modules/magic-wormhole-transit-relay { };
+  magic-wormhole-transit-relay =
+    callPackage ../development/python-modules/magic-wormhole-transit-relay
+      { };
 
   magika = callPackage ../development/python-modules/magika { };
 
@@ -7996,7 +8391,9 @@ self: super: with self; {
 
   manifestoo-core = callPackage ../development/python-modules/manifestoo-core { };
 
-  manifestparser = callPackage ../development/python-modules/marionette-harness/manifestparser.nix { };
+  manifestparser =
+    callPackage ../development/python-modules/marionette-harness/manifestparser.nix
+      { };
 
   manuel = callPackage ../development/python-modules/manuel { };
 
@@ -8026,9 +8423,9 @@ self: super: with self; {
 
   markdown-macros = callPackage ../development/python-modules/markdown-macros { };
 
-  markdownify  = callPackage ../development/python-modules/markdownify { };
+  markdownify = callPackage ../development/python-modules/markdownify { };
 
-  markitdown  = callPackage ../development/python-modules/markitdown { };
+  markitdown = callPackage ../development/python-modules/markitdown { };
 
   marko = callPackage ../development/python-modules/marko { };
 
@@ -8108,7 +8505,17 @@ self: super: with self; {
     inherit buildPythonPackage pythonOlder pythonAtLeast;
     # when next release contains numpy2 support unpin
     # https://github.com/enthought/mayavi/pull/1315
-    inherit (self) pyface pygments numpy_1 packaging vtk traitsui envisage apptools pyqt5;
+    inherit (self)
+      pyface
+      pygments
+      numpy_1
+      packaging
+      vtk
+      traitsui
+      envisage
+      apptools
+      pyqt5
+      ;
   };
 
   mayim = callPackage ../development/python-modules/mayim { };
@@ -8143,7 +8550,7 @@ self: super: with self; {
   mdformat-gfm = callPackage ../development/python-modules/mdformat-gfm { };
   mdformat-gfm-alerts = callPackage ../development/python-modules/mdformat-gfm-alerts { };
   mdformat-mkdocs = callPackage ../development/python-modules/mdformat-mkdocs { };
-  mdformat-myst = callPackage ../development/python-modules/mdformat-myst{ };
+  mdformat-myst = callPackage ../development/python-modules/mdformat-myst { };
   mdformat-nix-alejandra = callPackage ../development/python-modules/mdformat-nix-alejandra { };
   mdformat-simple-breaks = callPackage ../development/python-modules/mdformat-simple-breaks { };
   mdformat-tables = callPackage ../development/python-modules/mdformat-tables { };
@@ -8208,9 +8615,11 @@ self: super: with self; {
 
   mercantile = callPackage ../development/python-modules/mercantile { };
 
-  mercurial = toPythonModule (pkgs.mercurial.override {
-    python3Packages = self;
-  });
+  mercurial = toPythonModule (
+    pkgs.mercurial.override {
+      python3Packages = self;
+    }
+  );
 
   merge3 = callPackage ../development/python-modules/merge3 { };
 
@@ -8234,10 +8643,12 @@ self: super: with self; {
 
   meshtastic = callPackage ../development/python-modules/meshtastic { };
 
-  meson = toPythonModule ((pkgs.meson.override { python3 = python; }).overridePythonAttrs
-    (oldAttrs: { # We do not want the setup hook in Python packages because the build is performed differently.
+  meson = toPythonModule (
+    (pkgs.meson.override { python3 = python; }).overridePythonAttrs (oldAttrs: {
+      # We do not want the setup hook in Python packages because the build is performed differently.
       setupHook = null;
-    }));
+    })
+  );
 
   mesonpep517 = callPackage ../development/python-modules/mesonpep517 { };
 
@@ -8283,21 +8694,35 @@ self: super: with self; {
 
   microdata = callPackage ../development/python-modules/microdata { };
 
-  microsoft-kiota-abstractions = callPackage ../development/python-modules/microsoft-kiota-abstractions { };
+  microsoft-kiota-abstractions =
+    callPackage ../development/python-modules/microsoft-kiota-abstractions
+      { };
 
-  microsoft-kiota-authentication-azure = callPackage ../development/python-modules/microsoft-kiota-authentication-azure { };
+  microsoft-kiota-authentication-azure =
+    callPackage ../development/python-modules/microsoft-kiota-authentication-azure
+      { };
 
   microsoft-kiota-http = callPackage ../development/python-modules/microsoft-kiota-http { };
 
-  microsoft-kiota-serialization-form = callPackage ../development/python-modules/microsoft-kiota-serialization-form { };
+  microsoft-kiota-serialization-form =
+    callPackage ../development/python-modules/microsoft-kiota-serialization-form
+      { };
 
-  microsoft-kiota-serialization-json = callPackage ../development/python-modules/microsoft-kiota-serialization-json { };
+  microsoft-kiota-serialization-json =
+    callPackage ../development/python-modules/microsoft-kiota-serialization-json
+      { };
 
-  microsoft-kiota-serialization-multipart = callPackage ../development/python-modules/microsoft-kiota-serialization-multipart { };
+  microsoft-kiota-serialization-multipart =
+    callPackage ../development/python-modules/microsoft-kiota-serialization-multipart
+      { };
 
-  microsoft-kiota-serialization-text = callPackage ../development/python-modules/microsoft-kiota-serialization-text { };
+  microsoft-kiota-serialization-text =
+    callPackage ../development/python-modules/microsoft-kiota-serialization-text
+      { };
 
-  microsoft-security-utilities-secret-masker = callPackage ../development/python-modules/microsoft-security-utilities-secret-masker { };
+  microsoft-security-utilities-secret-masker =
+    callPackage ../development/python-modules/microsoft-security-utilities-secret-masker
+      { };
 
   midea-beautiful-air = callPackage ../development/python-modules/midea-beautiful-air { };
 
@@ -8319,10 +8744,12 @@ self: super: with self; {
 
   millheater = callPackage ../development/python-modules/millheater { };
 
-  mim-solvers = toPythonModule (pkgs.mim-solvers.override {
-    python3Packages = self;
-    pythonSupport = true;
-  });
+  mim-solvers = toPythonModule (
+    pkgs.mim-solvers.override {
+      python3Packages = self;
+      pythonSupport = true;
+    }
+  );
 
   minari = callPackage ../development/python-modules/minari { };
 
@@ -8351,9 +8778,12 @@ self: super: with self; {
 
   minimock = callPackage ../development/python-modules/minimock { };
 
-  mininet-python = (toPythonModule (pkgs.mininet.override {
-    python3 = python;
-  })).py;
+  mininet-python =
+    (toPythonModule (
+      pkgs.mininet.override {
+        python3 = python;
+      }
+    )).py;
 
   minio = callPackage ../development/python-modules/minio { };
 
@@ -8400,7 +8830,9 @@ self: super: with self; {
   mkdocs-autolinks-plugin = callPackage ../development/python-modules/mkdocs-autolinks-plugin { };
 
   mkdocs-autorefs = callPackage ../development/python-modules/mkdocs-autorefs { };
-  mkdocs-awesome-pages-plugin = callPackage ../development/python-modules/mkdocs-awesome-pages-plugin { };
+  mkdocs-awesome-pages-plugin =
+    callPackage ../development/python-modules/mkdocs-awesome-pages-plugin
+      { };
 
   mkdocs-drawio-exporter = callPackage ../development/python-modules/mkdocs-drawio-exporter { };
 
@@ -8410,9 +8842,13 @@ self: super: with self; {
 
   mkdocs-git-authors-plugin = callPackage ../development/python-modules/mkdocs-git-authors-plugin { };
 
-  mkdocs-git-committers-plugin-2 = callPackage ../development/python-modules/mkdocs-git-committers-plugin-2 { };
+  mkdocs-git-committers-plugin-2 =
+    callPackage ../development/python-modules/mkdocs-git-committers-plugin-2
+      { };
 
-  mkdocs-git-revision-date-localized-plugin = callPackage ../development/python-modules/mkdocs-git-revision-date-localized-plugin { };
+  mkdocs-git-revision-date-localized-plugin =
+    callPackage ../development/python-modules/mkdocs-git-revision-date-localized-plugin
+      { };
 
   mkdocs-gitlab = callPackage ../development/python-modules/mkdocs-gitlab-plugin { };
 
@@ -8426,7 +8862,9 @@ self: super: with self; {
 
   mkdocs-material = callPackage ../development/python-modules/mkdocs-material { };
 
-  mkdocs-material-extensions = callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix { };
+  mkdocs-material-extensions =
+    callPackage ../development/python-modules/mkdocs-material/mkdocs-material-extensions.nix
+      { };
 
   mkdocs-mermaid2-plugin = callPackage ../development/python-modules/mkdocs-mermaid2-plugin { };
 
@@ -8460,10 +8898,12 @@ self: super: with self; {
 
   mlxtend = callPackage ../development/python-modules/mlxtend { };
 
-  mlt = toPythonModule (pkgs.mlt.override {
-    python3 = python;
-    enablePython = true;
-  });
+  mlt = toPythonModule (
+    pkgs.mlt.override {
+      python3 = python;
+      enablePython = true;
+    }
+  );
 
   mmcif-pdbx = callPackage ../development/python-modules/mmcif-pdbx { };
 
@@ -9129,7 +9569,7 @@ self: super: with self; {
     mypy-boto3-workspaces
     mypy-boto3-workspaces-web
     mypy-boto3-xray
-  ;
+    ;
 
   mypy-extensions = callPackage ../development/python-modules/mypy/extensions.nix { };
 
@@ -9183,13 +9623,18 @@ self: super: with self; {
 
   natural = callPackage ../development/python-modules/natural { };
 
-  ndcurves = toPythonModule (pkgs.ndcurves.override { python3Packages = self; pythonSupport = true; });
+  ndcurves = toPythonModule (
+    pkgs.ndcurves.override {
+      python3Packages = self;
+      pythonSupport = true;
+    }
+  );
 
   nomadnet = callPackage ../development/python-modules/nomadnet { };
 
   nonbloat-db = callPackage ../development/python-modules/nonbloat-db { };
 
-  noneprompt = callPackage ../development/python-modules/noneprompt {  };
+  noneprompt = callPackage ../development/python-modules/noneprompt { };
 
   nox = callPackage ../development/python-modules/nox { };
 
@@ -9291,7 +9736,12 @@ self: super: with self; {
 
   nessclient = callPackage ../development/python-modules/nessclient { };
 
-  nest = toPythonModule(pkgs.nest-mpi.override { withPython = true; python3 = python; });
+  nest = toPythonModule (
+    pkgs.nest-mpi.override {
+      withPython = true;
+      python3 = python;
+    }
+  );
 
   nest-asyncio = callPackage ../development/python-modules/nest-asyncio { };
 
@@ -9313,11 +9763,15 @@ self: super: with self; {
 
   netbox-floorplan-plugin = callPackage ../development/python-modules/netbox-floorplan-plugin { };
 
-  netbox-interface-synchronization = callPackage ../development/python-modules/netbox-interface-synchronization { };
+  netbox-interface-synchronization =
+    callPackage ../development/python-modules/netbox-interface-synchronization
+      { };
 
   netbox-napalm-plugin = callPackage ../development/python-modules/netbox-napalm-plugin { };
 
-  netbox-plugin-prometheus-sd = callPackage ../development/python-modules/netbox-plugin-prometheus-sd { };
+  netbox-plugin-prometheus-sd =
+    callPackage ../development/python-modules/netbox-plugin-prometheus-sd
+      { };
 
   netbox-qrcode = callPackage ../development/python-modules/netbox-qrcode { };
 
@@ -9455,13 +9909,15 @@ self: super: with self; {
 
   nlpcloud = callPackage ../development/python-modules/nlpcloud { };
 
-  nlpo3 =  callPackage ../development/python-modules/nlpo3 { };
+  nlpo3 = callPackage ../development/python-modules/nlpo3 { };
 
   nltk = callPackage ../development/python-modules/nltk { };
 
-  nnpdf = toPythonModule (pkgs.nnpdf.override {
-    python3 = python;
-  });
+  nnpdf = toPythonModule (
+    pkgs.nnpdf.override {
+      python3 = python;
+    }
+  );
 
   nmapthon2 = callPackage ../development/python-modules/nmapthon2 { };
 
@@ -9505,7 +9961,9 @@ self: super: with self; {
 
   notifications-android-tv = callPackage ../development/python-modules/notifications-android-tv { };
 
-  notifications-python-client = callPackage ../development/python-modules/notifications-python-client { };
+  notifications-python-client =
+    callPackage ../development/python-modules/notifications-python-client
+      { };
 
   notify-events = callPackage ../development/python-modules/notify-events { };
 
@@ -9531,7 +9989,7 @@ self: super: with self; {
 
   nplusone = callPackage ../development/python-modules/nplusone { };
 
-  nptyping  = callPackage ../development/python-modules/nptyping { };
+  nptyping = callPackage ../development/python-modules/nptyping { };
 
   npyscreen = callPackage ../development/python-modules/npyscreen { };
 
@@ -9605,7 +10063,7 @@ self: super: with self; {
 
   petl = callPackage ../development/python-modules/petl { };
 
-  plugp100 = callPackage ../development/python-modules/plugp100 {};
+  plugp100 = callPackage ../development/python-modules/plugp100 { };
 
   python-bugzilla = callPackage ../development/python-modules/python-bugzilla { };
 
@@ -9824,7 +10282,7 @@ self: super: with self; {
   openapi3 = callPackage ../development/python-modules/openapi3 { };
 
   openbabel-bindings = callPackage ../development/python-modules/openbabel-bindings {
-      openbabel = callPackage ../development/libraries/openbabel { inherit (self) python; };
+    openbabel = callPackage ../development/libraries/openbabel { inherit (self) python; };
   };
 
   opencensus = callPackage ../development/python-modules/opencensus { };
@@ -9835,10 +10293,12 @@ self: super: with self; {
 
   opencontainers = callPackage ../development/python-modules/opencontainers { };
 
-  opencv4 = toPythonModule (pkgs.opencv4.override {
-    enablePython = true;
-    pythonPackages = self;
-  });
+  opencv4 = toPythonModule (
+    pkgs.opencv4.override {
+      enablePython = true;
+      pythonPackages = self;
+    }
+  );
 
   opencv-python = callPackage ../development/python-modules/opencv-python { };
 
@@ -9852,10 +10312,12 @@ self: super: with self; {
 
   openidc-client = callPackage ../development/python-modules/openidc-client { };
 
-  openmm = toPythonModule (pkgs.openmm.override {
-    python3Packages = self;
-    enablePython = true;
-  });
+  openmm = toPythonModule (
+    pkgs.openmm.override {
+      python3Packages = self;
+      enablePython = true;
+    }
+  );
 
   openpyxl = callPackage ../development/python-modules/openpyxl { };
 
@@ -9887,51 +10349,95 @@ self: super: with self; {
 
   opentelemetry-api = callPackage ../development/python-modules/opentelemetry-api { };
 
-  opentelemetry-exporter-otlp = callPackage ../development/python-modules/opentelemetry-exporter-otlp { };
+  opentelemetry-exporter-otlp =
+    callPackage ../development/python-modules/opentelemetry-exporter-otlp
+      { };
 
-  opentelemetry-exporter-otlp-proto-common = callPackage ../development/python-modules/opentelemetry-exporter-otlp-proto-common { };
+  opentelemetry-exporter-otlp-proto-common =
+    callPackage ../development/python-modules/opentelemetry-exporter-otlp-proto-common
+      { };
 
-  opentelemetry-exporter-otlp-proto-grpc = callPackage ../development/python-modules/opentelemetry-exporter-otlp-proto-grpc { };
+  opentelemetry-exporter-otlp-proto-grpc =
+    callPackage ../development/python-modules/opentelemetry-exporter-otlp-proto-grpc
+      { };
 
-  opentelemetry-exporter-otlp-proto-http = callPackage ../development/python-modules/opentelemetry-exporter-otlp-proto-http { };
+  opentelemetry-exporter-otlp-proto-http =
+    callPackage ../development/python-modules/opentelemetry-exporter-otlp-proto-http
+      { };
 
-  opentelemetry-exporter-prometheus = callPackage ../development/python-modules/opentelemetry-exporter-prometheus { };
+  opentelemetry-exporter-prometheus =
+    callPackage ../development/python-modules/opentelemetry-exporter-prometheus
+      { };
 
-  opentelemetry-instrumentation = callPackage ../development/python-modules/opentelemetry-instrumentation { };
+  opentelemetry-instrumentation =
+    callPackage ../development/python-modules/opentelemetry-instrumentation
+      { };
 
-  opentelemetry-instrumentation-aiohttp-client = callPackage ../development/python-modules/opentelemetry-instrumentation-aiohttp-client { };
+  opentelemetry-instrumentation-aiohttp-client =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-aiohttp-client
+      { };
 
-  opentelemetry-instrumentation-asgi = callPackage ../development/python-modules/opentelemetry-instrumentation-asgi { };
+  opentelemetry-instrumentation-asgi =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-asgi
+      { };
 
-  opentelemetry-instrumentation-celery = callPackage ../development/python-modules/opentelemetry-instrumentation-celery { };
+  opentelemetry-instrumentation-celery =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-celery
+      { };
 
-  opentelemetry-instrumentation-botocore = callPackage ../development/python-modules/opentelemetry-instrumentation-botocore { };
+  opentelemetry-instrumentation-botocore =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-botocore
+      { };
 
-  opentelemetry-instrumentation-dbapi = callPackage ../development/python-modules/opentelemetry-instrumentation-dbapi { };
+  opentelemetry-instrumentation-dbapi =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-dbapi
+      { };
 
-  opentelemetry-instrumentation-django = callPackage ../development/python-modules/opentelemetry-instrumentation-django { };
+  opentelemetry-instrumentation-django =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-django
+      { };
 
-  opentelemetry-instrumentation-fastapi = callPackage ../development/python-modules/opentelemetry-instrumentation-fastapi { };
+  opentelemetry-instrumentation-fastapi =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-fastapi
+      { };
 
-  opentelemetry-instrumentation-flask = callPackage ../development/python-modules/opentelemetry-instrumentation-flask { };
+  opentelemetry-instrumentation-flask =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-flask
+      { };
 
-  opentelemetry-instrumentation-grpc = callPackage ../development/python-modules/opentelemetry-instrumentation-grpc { };
+  opentelemetry-instrumentation-grpc =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-grpc
+      { };
 
-  opentelemetry-instrumentation-logging = callPackage ../development/python-modules/opentelemetry-instrumentation-logging { };
+  opentelemetry-instrumentation-logging =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-logging
+      { };
 
-  opentelemetry-instrumentation-psycopg2 = callPackage ../development/python-modules/opentelemetry-instrumentation-psycopg2 { };
+  opentelemetry-instrumentation-psycopg2 =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-psycopg2
+      { };
 
-  opentelemetry-instrumentation-requests = callPackage ../development/python-modules/opentelemetry-instrumentation-requests { };
+  opentelemetry-instrumentation-requests =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-requests
+      { };
 
-  opentelemetry-instrumentation-redis = callPackage ../development/python-modules/opentelemetry-instrumentation-redis { };
+  opentelemetry-instrumentation-redis =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-redis
+      { };
 
-  opentelemetry-instrumentation-wsgi = callPackage ../development/python-modules/opentelemetry-instrumentation-wsgi { };
+  opentelemetry-instrumentation-wsgi =
+    callPackage ../development/python-modules/opentelemetry-instrumentation-wsgi
+      { };
 
-  opentelemetry-propagator-aws-xray = callPackage ../development/python-modules/opentelemetry-propagator-aws-xray { };
+  opentelemetry-propagator-aws-xray =
+    callPackage ../development/python-modules/opentelemetry-propagator-aws-xray
+      { };
 
   opentelemetry-proto = callPackage ../development/python-modules/opentelemetry-proto { };
 
-  opentelemetry-semantic-conventions = callPackage ../development/python-modules/opentelemetry-semantic-conventions { };
+  opentelemetry-semantic-conventions =
+    callPackage ../development/python-modules/opentelemetry-semantic-conventions
+      { };
 
   opentelemetry-sdk = callPackage ../development/python-modules/opentelemetry-sdk { };
 
@@ -9939,10 +10445,12 @@ self: super: with self; {
 
   opentelemetry-util-http = callPackage ../development/python-modules/opentelemetry-util-http { };
 
-  openturns = toPythonModule (pkgs.openturns.override {
-    python3Packages = self;
-    enablePython = true;
-  });
+  openturns = toPythonModule (
+    pkgs.openturns.override {
+      python3Packages = self;
+      enablePython = true;
+    }
+  );
 
   opentsne = callPackage ../development/python-modules/opentsne { };
 
@@ -10183,7 +10691,9 @@ self: super: with self; {
 
   param = callPackage ../development/python-modules/param { };
 
-  parameter-expansion-patched = callPackage ../development/python-modules/parameter-expansion-patched { };
+  parameter-expansion-patched =
+    callPackage ../development/python-modules/parameter-expansion-patched
+      { };
 
   parameterized = callPackage ../development/python-modules/parameterized { };
 
@@ -10386,6 +10896,8 @@ self: super: with self; {
 
   periodiq = callPackage ../development/python-modules/periodiq { };
 
+  permchain = callPackage ../development/python-modules/permchain { };
+
   permissionedforms = callPackage ../development/python-modules/permissionedforms { };
 
   persim = callPackage ../development/python-modules/persim { };
@@ -10400,12 +10912,14 @@ self: super: with self; {
 
   pesq = callPackage ../development/python-modules/pesq { };
 
-  petsc4py = toPythonModule (pkgs.petsc.override {
-    python3 = python;
-    python3Packages = self;
-    withPetsc4py = true;
-    withFullDeps = true;
-  });
+  petsc4py = toPythonModule (
+    pkgs.petsc.override {
+      python3 = python;
+      python3Packages = self;
+      withPetsc4py = true;
+      withFullDeps = true;
+    }
+  );
 
   pex = callPackage ../development/python-modules/pex { };
 
@@ -10551,7 +11065,9 @@ self: super: with self; {
 
   pi1wire = callPackage ../development/python-modules/pi1wire { };
 
-  piano-transcription-inference = callPackage ../development/python-modules/piano-transcription-inference { };
+  piano-transcription-inference =
+    callPackage ../development/python-modules/piano-transcription-inference
+      { };
 
   piccata = callPackage ../development/python-modules/piccata { };
 
@@ -10600,7 +11116,7 @@ self: super: with self; {
       libwebp
       openjpeg
       zlib
-    ;
+      ;
     inherit (pkgs.xorg) libxcb;
   };
 
@@ -10612,10 +11128,12 @@ self: super: with self; {
 
   pinboard = callPackage ../development/python-modules/pinboard { };
 
-  pinocchio = toPythonModule (pkgs.pinocchio.override {
-    pythonSupport = true;
-    python3Packages = self;
-  });
+  pinocchio = toPythonModule (
+    pkgs.pinocchio.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   pint = callPackage ../development/python-modules/pint { };
 
@@ -10659,10 +11177,13 @@ self: super: with self; {
 
   pixel-ring = callPackage ../development/python-modules/pixel-ring { };
 
-  pjsua2 = (toPythonModule (pkgs.pjsip.override {
-    pythonSupport = true;
-    python3 = self.python;
-  })).py;
+  pjsua2 =
+    (toPythonModule (
+      pkgs.pjsip.override {
+        pythonSupport = true;
+        python3 = self.python;
+      }
+    )).py;
 
   pkce = callPackage ../development/python-modules/pkce { };
 
@@ -10710,9 +11231,19 @@ self: super: with self; {
 
   prosemirror = callPackage ../development/python-modules/prosemirror { };
 
-  proxsuite = toPythonModule (pkgs.proxsuite.override { pythonSupport = true; python3Packages = self; });
+  proxsuite = toPythonModule (
+    pkgs.proxsuite.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
-  proxsuite-nlp = toPythonModule (pkgs.proxsuite-nlp.override { pythonSupport = true; python3Packages = self; });
+  proxsuite-nlp = toPythonModule (
+    pkgs.proxsuite-nlp.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   proxy-tools = callPackage ../development/python-modules/proxy-tools { };
 
@@ -10724,10 +11255,12 @@ self: super: with self; {
 
   py7zr = callPackage ../development/python-modules/py7zr { };
 
-  pyabpoa = toPythonModule (pkgs.abpoa.override {
-    enablePython = true;
-    python3Packages = self;
-  });
+  pyabpoa = toPythonModule (
+    pkgs.abpoa.override {
+      enablePython = true;
+      python3Packages = self;
+    }
+  );
 
   pyaehw4a1 = callPackage ../development/python-modules/pyaehw4a1 { };
 
@@ -11030,7 +11563,12 @@ self: super: with self; {
 
   python-xapp = callPackage ../development/python-modules/python-xapp {
     inherit (pkgs.buildPackages) meson;
-    inherit (pkgs) gtk3 gobject-introspection polkit xapp;
+    inherit (pkgs)
+      gtk3
+      gobject-introspection
+      polkit
+      xapp
+      ;
   };
 
   python-tado = callPackage ../development/python-modules/python-tado { };
@@ -11095,9 +11633,11 @@ self: super: with self; {
 
   plexwebsocket = callPackage ../development/python-modules/plexwebsocket { };
 
-  plfit = toPythonModule (pkgs.plfit.override {
-    inherit (self) python;
-  });
+  plfit = toPythonModule (
+    pkgs.plfit.override {
+      inherit (self) python;
+    }
+  );
 
   plone-testing = callPackage ../development/python-modules/plone-testing { };
 
@@ -11262,7 +11802,9 @@ self: super: with self; {
 
   praw = callPackage ../development/python-modules/praw { };
 
-  prayer-times-calculator-offline = callPackage ../development/python-modules/prayer-times-calculator-offline { };
+  prayer-times-calculator-offline =
+    callPackage ../development/python-modules/prayer-times-calculator-offline
+      { };
 
   precis-i18n = callPackage ../development/python-modules/precis-i18n { };
 
@@ -11316,7 +11858,9 @@ self: super: with self; {
 
   prometheus-client = callPackage ../development/python-modules/prometheus-client { };
 
-  prometheus-fastapi-instrumentator = callPackage ../development/python-modules/prometheus-fastapi-instrumentator { };
+  prometheus-fastapi-instrumentator =
+    callPackage ../development/python-modules/prometheus-fastapi-instrumentator
+      { };
 
   prometheus-flask-exporter = callPackage ../development/python-modules/prometheus-flask-exporter { };
 
@@ -11357,7 +11901,9 @@ self: super: with self; {
 
   proton-vpn-api-core = callPackage ../development/python-modules/proton-vpn-api-core { };
 
-  proton-vpn-network-manager = callPackage ../development/python-modules/proton-vpn-network-manager { };
+  proton-vpn-network-manager =
+    callPackage ../development/python-modules/proton-vpn-network-manager
+      { };
 
   protonup-ng = callPackage ../development/python-modules/protonup-ng { };
 
@@ -11380,7 +11926,8 @@ self: super: with self; {
   psd-tools = callPackage ../development/python-modules/psd-tools { };
 
   psutil = callPackage ../development/python-modules/psutil {
-    stdenv = if pkgs.stdenv.hostPlatform.isDarwin then pkgs.overrideSDK pkgs.stdenv "11.0" else pkgs.stdenv;
+    stdenv =
+      if pkgs.stdenv.hostPlatform.isDarwin then pkgs.overrideSDK pkgs.stdenv "11.0" else pkgs.stdenv;
     inherit (pkgs.darwin.apple_sdk.frameworks) CoreFoundation IOKit;
   };
 
@@ -11442,7 +11989,9 @@ self: super: with self; {
 
   pure-python-adb = callPackage ../development/python-modules/pure-python-adb { };
 
-  pure-python-adb-homeassistant = callPackage ../development/python-modules/pure-python-adb-homeassistant { };
+  pure-python-adb-homeassistant =
+    callPackage ../development/python-modules/pure-python-adb-homeassistant
+      { };
 
   puremagic = callPackage ../development/python-modules/puremagic { };
 
@@ -11848,7 +12397,7 @@ self: super: with self; {
 
   pydrive2 = callPackage ../development/python-modules/pydrive2 { };
 
-  pydroid-ipcam = callPackage ../development/python-modules/pydroid-ipcam  { };
+  pydroid-ipcam = callPackage ../development/python-modules/pydroid-ipcam { };
 
   pydruid = callPackage ../development/python-modules/pydruid { };
 
@@ -12528,10 +13077,12 @@ self: super: with self; {
 
   pypager = callPackage ../development/python-modules/pypager { };
 
-  pypamtest = toPythonModule (pkgs.libpam-wrapper.override {
-    enablePython = true;
-    inherit python;
-  });
+  pypamtest = toPythonModule (
+    pkgs.libpam-wrapper.override {
+      enablePython = true;
+      inherit python;
+    }
+  );
 
   pypalazzetti = callPackage ../development/python-modules/pypalazzetti { };
 
@@ -12585,7 +13136,7 @@ self: super: with self; {
 
   pypitoken = callPackage ../development/python-modules/pypitoken { };
 
-  pyplaato  = callPackage ../development/python-modules/pyplaato { };
+  pyplaato = callPackage ../development/python-modules/pyplaato { };
 
   pyplatec = callPackage ../development/python-modules/pyplatec { };
 
@@ -12649,21 +13200,44 @@ self: super: with self; {
   pyqt6-webengine = callPackage ../development/python-modules/pyqt6-webengine { };
 
   pyqt3d = pkgs.libsForQt5.callPackage ../development/python-modules/pyqt3d {
-    inherit (self) buildPythonPackage pyqt5 pyqt-builder python pythonOlder
-      setuptools sip;
+    inherit (self)
+      buildPythonPackage
+      pyqt5
+      pyqt-builder
+      python
+      pythonOlder
+      setuptools
+      sip
+      ;
   };
 
   pyqtchart = pkgs.libsForQt5.callPackage ../development/python-modules/pyqtchart {
-    inherit (self) buildPythonPackage pyqt5 pyqt-builder python pythonOlder
-      setuptools sip;
+    inherit (self)
+      buildPythonPackage
+      pyqt5
+      pyqt-builder
+      python
+      pythonOlder
+      setuptools
+      sip
+      ;
   };
 
   pyqtdarktheme = callPackage ../development/python-modules/pyqtdarktheme { };
 
-  pyqtdatavisualization = pkgs.libsForQt5.callPackage ../development/python-modules/pyqtdatavisualization {
-    inherit (self) buildPythonPackage pyqt5 pyqt-builder python pythonOlder
-      setuptools sip;
-  };
+  pyqtdatavisualization =
+    pkgs.libsForQt5.callPackage ../development/python-modules/pyqtdatavisualization
+      {
+        inherit (self)
+          buildPythonPackage
+          pyqt5
+          pyqt-builder
+          python
+          pythonOlder
+          setuptools
+          sip
+          ;
+      };
 
   pyqtgraph = callPackage ../development/python-modules/pyqtgraph { };
 
@@ -12709,21 +13283,27 @@ self: super: with self; {
 
   pyreadstat = callPackage ../development/python-modules/pyreadstat { };
 
-  pyrealsense2 = toPythonModule (pkgs.librealsense.override {
-    enablePython = true;
-    pythonPackages = self;
-  });
+  pyrealsense2 = toPythonModule (
+    pkgs.librealsense.override {
+      enablePython = true;
+      pythonPackages = self;
+    }
+  );
 
-  pyrealsense2WithCuda = toPythonModule (pkgs.librealsenseWithCuda.override {
-    cudaSupport = true;
-    enablePython = true;
-    pythonPackages = self;
-  });
+  pyrealsense2WithCuda = toPythonModule (
+    pkgs.librealsenseWithCuda.override {
+      cudaSupport = true;
+      enablePython = true;
+      pythonPackages = self;
+    }
+  );
 
-  pyrealsense2WithoutCuda = toPythonModule (pkgs.librealsenseWithoutCuda.override {
-    enablePython = true;
-    pythonPackages = self;
-  });
+  pyrealsense2WithoutCuda = toPythonModule (
+    pkgs.librealsenseWithoutCuda.override {
+      enablePython = true;
+      pythonPackages = self;
+    }
+  );
 
   pyrect = callPackage ../development/python-modules/pyrect { };
 
@@ -12779,9 +13359,13 @@ self: super: with self; {
 
   pyscaffold = callPackage ../development/python-modules/pyscaffold { };
 
-  pyscaffoldext-cookiecutter = callPackage ../development/python-modules/pyscaffoldext-cookiecutter { };
+  pyscaffoldext-cookiecutter =
+    callPackage ../development/python-modules/pyscaffoldext-cookiecutter
+      { };
 
-  pyscaffoldext-custom-extension = callPackage ../development/python-modules/pyscaffoldext-custom-extension { };
+  pyscaffoldext-custom-extension =
+    callPackage ../development/python-modules/pyscaffoldext-custom-extension
+      { };
 
   pyscaffoldext-django = callPackage ../development/python-modules/pyscaffoldext-django { };
 
@@ -12809,9 +13393,11 @@ self: super: with self; {
 
   pysdl2 = callPackage ../development/python-modules/pysdl2 { };
 
-  pysearpc = toPythonModule (pkgs.libsearpc.override {
-    python3 = self.python;
-  });
+  pysearpc = toPythonModule (
+    pkgs.libsearpc.override {
+      python3 = self.python;
+    }
+  );
 
   pysecuritas = callPackage ../development/python-modules/pysecuritas { };
 
@@ -12833,23 +13419,33 @@ self: super: with self; {
 
   pyshp = callPackage ../development/python-modules/pyshp { };
 
-  pyside2-tools = toPythonModule (callPackage ../development/python-modules/pyside2-tools {
-    inherit (pkgs) cmake qt5;
-  });
+  pyside2-tools = toPythonModule (
+    callPackage ../development/python-modules/pyside2-tools {
+      inherit (pkgs) cmake qt5;
+    }
+  );
 
-  pyside2 = toPythonModule (callPackage ../development/python-modules/pyside2 {
-    inherit (pkgs) cmake ninja qt5;
-  });
+  pyside2 = toPythonModule (
+    callPackage ../development/python-modules/pyside2 {
+      inherit (pkgs) cmake ninja qt5;
+    }
+  );
 
-  pyside6 = toPythonModule (callPackage ../development/python-modules/pyside6 {
-    inherit (pkgs) cmake ninja;
-  });
+  pyside6 = toPythonModule (
+    callPackage ../development/python-modules/pyside6 {
+      inherit (pkgs) cmake ninja;
+    }
+  );
 
   pysigma = callPackage ../development/python-modules/pysigma { };
 
-  pysigma-backend-elasticsearch = callPackage ../development/python-modules/pysigma-backend-elasticsearch { };
+  pysigma-backend-elasticsearch =
+    callPackage ../development/python-modules/pysigma-backend-elasticsearch
+      { };
 
-  pysigma-backend-opensearch = callPackage ../development/python-modules/pysigma-backend-opensearch { };
+  pysigma-backend-opensearch =
+    callPackage ../development/python-modules/pysigma-backend-opensearch
+      { };
 
   pysigma-backend-qradar = callPackage ../development/python-modules/pysigma-backend-qradar { };
 
@@ -12857,11 +13453,15 @@ self: super: with self; {
 
   pysigma-backend-sqlite = callPackage ../development/python-modules/pysigma-backend-sqlite { };
 
-  pysigma-backend-insightidr = callPackage ../development/python-modules/pysigma-backend-insightidr { };
+  pysigma-backend-insightidr =
+    callPackage ../development/python-modules/pysigma-backend-insightidr
+      { };
 
   pysigma-backend-loki = callPackage ../development/python-modules/pysigma-backend-loki { };
 
-  pysigma-pipeline-crowdstrike = callPackage ../development/python-modules/pysigma-pipeline-crowdstrike { };
+  pysigma-pipeline-crowdstrike =
+    callPackage ../development/python-modules/pysigma-pipeline-crowdstrike
+      { };
 
   pysigma-pipeline-sysmon = callPackage ../development/python-modules/pysigma-pipeline-sysmon { };
 
@@ -12990,7 +13590,12 @@ self: super: with self; {
   pysvg-py3 = callPackage ../development/python-modules/pysvg-py3 { };
 
   pysvn = callPackage ../development/python-modules/pysvn {
-    inherit (pkgs) bash subversion apr aprutil;
+    inherit (pkgs)
+      bash
+      subversion
+      apr
+      aprutil
+      ;
   };
 
   pyswitchbee = callPackage ../development/python-modules/pyswitchbee { };
@@ -13070,7 +13675,7 @@ self: super: with self; {
 
   pytest-base-url = callPackage ../development/python-modules/pytest-base-url { };
 
-  pytest-cases = callPackage ../development/python-modules/pytest-cases{ };
+  pytest-cases = callPackage ../development/python-modules/pytest-cases { };
 
   pytest-catchlog = callPackage ../development/python-modules/pytest-catchlog { };
 
@@ -13196,7 +13801,7 @@ self: super: with self; {
 
   pytest-parallel = callPackage ../development/python-modules/pytest-parallel { };
 
-  pytest-playwright = callPackage ../development/python-modules/pytest-playwright {};
+  pytest-playwright = callPackage ../development/python-modules/pytest-playwright { };
 
   pytest-plt = callPackage ../development/python-modules/pytest-plt { };
 
@@ -13412,7 +14017,9 @@ self: super: with self; {
 
   python-hglib = callPackage ../development/python-modules/python-hglib { };
 
-  python-homeassistant-analytics = callPackage ../development/python-modules/python-homeassistant-analytics { };
+  python-homeassistant-analytics =
+    callPackage ../development/python-modules/python-homeassistant-analytics
+      { };
 
   python-homewizard-energy = callPackage ../development/python-modules/python-homewizard-energy { };
 
@@ -13474,7 +14081,17 @@ self: super: with self; {
   python-manilaclient = callPackage ../development/python-modules/python-manilaclient { };
 
   python-mapnik = callPackage ../development/python-modules/python-mapnik rec {
-    inherit (pkgs) pkg-config cairo icu libjpeg libpng libtiff libwebp proj zlib;
+    inherit (pkgs)
+      pkg-config
+      cairo
+      icu
+      libjpeg
+      libpng
+      libtiff
+      libwebp
+      proj
+      zlib
+      ;
     boost = pkgs.boost.override {
       enablePython = true;
       inherit python;
@@ -13521,12 +14138,19 @@ self: super: with self; {
 
   python-oauth2 = callPackage ../development/python-modules/python-oauth2 { };
 
-  pythonocc-core = toPythonModule (callPackage ../development/python-modules/pythonocc-core {
-    inherit (pkgs) fontconfig rapidjson;
-    inherit (pkgs.xorg) libX11 libXi libXmu libXext;
-    inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
-    opencascade-occt = pkgs.opencascade-occt_7_6;
-  });
+  pythonocc-core = toPythonModule (
+    callPackage ../development/python-modules/pythonocc-core {
+      inherit (pkgs) fontconfig rapidjson;
+      inherit (pkgs.xorg)
+        libX11
+        libXi
+        libXmu
+        libXext
+        ;
+      inherit (pkgs.darwin.apple_sdk.frameworks) Cocoa;
+      opencascade-occt = pkgs.opencascade-occt_7_6;
+    }
+  );
 
   python-olm = callPackage ../development/python-modules/python-olm { };
 
@@ -13573,7 +14197,12 @@ self: super: with self; {
   python-roborock = callPackage ../development/python-modules/python-roborock { };
 
   python-rtmidi = callPackage ../development/python-modules/python-rtmidi {
-    inherit (pkgs.darwin.apple_sdk.frameworks) CoreAudio CoreMIDI CoreServices Foundation;
+    inherit (pkgs.darwin.apple_sdk.frameworks)
+      CoreAudio
+      CoreMIDI
+      CoreServices
+      Foundation
+      ;
   };
 
   python-sat = callPackage ../development/python-modules/python-sat { };
@@ -13938,7 +14567,7 @@ self: super: with self; {
 
   qiskit-terra = callPackage ../development/python-modules/qiskit-terra { };
 
-  qnap-qsw = callPackage ../development/python-modules/qnap-qsw{ };
+  qnap-qsw = callPackage ../development/python-modules/qnap-qsw { };
 
   qnapstats = callPackage ../development/python-modules/qnapstats { };
 
@@ -14099,7 +14728,7 @@ self: super: with self; {
 
   ray = callPackage ../development/python-modules/ray { };
 
-  raylib-python-cffi = callPackage ../development/python-modules/raylib-python-cffi {};
+  raylib-python-cffi = callPackage ../development/python-modules/raylib-python-cffi { };
 
   razdel = callPackage ../development/python-modules/razdel { };
 
@@ -14146,9 +14775,11 @@ self: super: with self; {
 
   recline = callPackage ../development/python-modules/recline { };
 
-  recoll = toPythonModule (pkgs.recoll.override {
-    python3Packages = self;
-  });
+  recoll = toPythonModule (
+    pkgs.recoll.override {
+      python3Packages = self;
+    }
+  );
 
   recommonmark = callPackage ../development/python-modules/recommonmark { };
 
@@ -14158,7 +14789,9 @@ self: super: with self; {
 
   recurring-ical-events = callPackage ../development/python-modules/recurring-ical-events { };
 
-  recursive-pth-loader = toPythonModule (callPackage ../development/python-modules/recursive-pth-loader { });
+  recursive-pth-loader = toPythonModule (
+    callPackage ../development/python-modules/recursive-pth-loader { }
+  );
 
   red-black-tree-mod = callPackage ../development/python-modules/red-black-tree-mod { };
 
@@ -14242,7 +14875,9 @@ self: super: with self; {
 
   repoze-lru = callPackage ../development/python-modules/repoze-lru { };
 
-  repoze-sphinx-autointerface = callPackage ../development/python-modules/repoze-sphinx-autointerface { };
+  repoze-sphinx-autointerface =
+    callPackage ../development/python-modules/repoze-sphinx-autointerface
+      { };
 
   repoze-who = callPackage ../development/python-modules/repoze-who { };
 
@@ -14410,9 +15045,11 @@ self: super: with self; {
 
   ritassist = callPackage ../development/python-modules/ritassist { };
 
-  rivet = toPythonModule (pkgs.rivet.override {
-    python3 = python;
-  });
+  rivet = toPythonModule (
+    pkgs.rivet.override {
+      python3 = python;
+    }
+  );
 
   rjpl = callPackage ../development/python-modules/rjpl { };
 
@@ -14456,17 +15093,25 @@ self: super: with self; {
 
   robotframework = callPackage ../development/python-modules/robotframework { };
 
-  robotframework-databaselibrary = callPackage ../development/python-modules/robotframework-databaselibrary { };
+  robotframework-databaselibrary =
+    callPackage ../development/python-modules/robotframework-databaselibrary
+      { };
 
   robotframework-excellib = callPackage ../development/python-modules/robotframework-excellib { };
 
-  robotframework-pythonlibcore = callPackage ../development/python-modules/robotframework-pythonlibcore { };
+  robotframework-pythonlibcore =
+    callPackage ../development/python-modules/robotframework-pythonlibcore
+      { };
 
   robotframework-requests = callPackage ../development/python-modules/robotframework-requests { };
 
-  robotframework-selenium2library = callPackage ../development/python-modules/robotframework-selenium2library { };
+  robotframework-selenium2library =
+    callPackage ../development/python-modules/robotframework-selenium2library
+      { };
 
-  robotframework-seleniumlibrary = callPackage ../development/python-modules/robotframework-seleniumlibrary { };
+  robotframework-seleniumlibrary =
+    callPackage ../development/python-modules/robotframework-seleniumlibrary
+      { };
 
   robotframework-sshlibrary = callPackage ../development/python-modules/robotframework-sshlibrary { };
 
@@ -14528,9 +15173,11 @@ self: super: with self; {
 
   rply = callPackage ../development/python-modules/rply { };
 
-  rpm = toPythonModule (pkgs.rpm.override {
-    python3 = self.python;
-  });
+  rpm = toPythonModule (
+    pkgs.rpm.override {
+      python3 = self.python;
+    }
+  );
 
   rpmfile = callPackage ../development/python-modules/rpmfile { };
 
@@ -14822,9 +15469,11 @@ self: super: with self; {
 
   seabreeze = callPackage ../development/python-modules/seabreeze { };
 
-  seaserv = toPythonModule (pkgs.seafile-server.override {
-    python3 = self.python;
-  });
+  seaserv = toPythonModule (
+    pkgs.seafile-server.override {
+      python3 = self.python;
+    }
+  );
 
   seasonal = callPackage ../development/python-modules/seasonal { };
 
@@ -14940,9 +15589,13 @@ self: super: with self; {
 
   setupmeta = callPackage ../development/python-modules/setupmeta { };
 
-  setuptools-changelog-shortener = callPackage ../development/python-modules/setuptools-changelog-shortener { };
+  setuptools-changelog-shortener =
+    callPackage ../development/python-modules/setuptools-changelog-shortener
+      { };
 
-  setuptools-declarative-requirements = callPackage ../development/python-modules/setuptools-declarative-requirements { };
+  setuptools-declarative-requirements =
+    callPackage ../development/python-modules/setuptools-declarative-requirements
+      { };
 
   setuptools-dso = callPackage ../development/python-modules/setuptools-dso { };
 
@@ -14962,7 +15615,9 @@ self: super: with self; {
 
   setuptools-scm = callPackage ../development/python-modules/setuptools-scm { };
 
-  setuptools-scm-git-archive = callPackage ../development/python-modules/setuptools-scm-git-archive { };
+  setuptools-scm-git-archive =
+    callPackage ../development/python-modules/setuptools-scm-git-archive
+      { };
 
   setuptools-trial = callPackage ../development/python-modules/setuptools-trial { };
 
@@ -15004,13 +15659,17 @@ self: super: with self; {
 
   shellingham = callPackage ../development/python-modules/shellingham { };
 
-  shiboken2 = toPythonModule (callPackage ../development/python-modules/shiboken2 {
-    inherit (pkgs) cmake llvmPackages_15 qt5;
-  });
+  shiboken2 = toPythonModule (
+    callPackage ../development/python-modules/shiboken2 {
+      inherit (pkgs) cmake llvmPackages_15 qt5;
+    }
+  );
 
-  shiboken6 = toPythonModule (callPackage ../development/python-modules/shiboken6 {
-    inherit (pkgs) cmake llvmPackages;
-  });
+  shiboken6 = toPythonModule (
+    callPackage ../development/python-modules/shiboken6 {
+      inherit (pkgs) cmake llvmPackages;
+    }
+  );
 
   shimmy = callPackage ../development/python-modules/shimmy { };
 
@@ -15140,10 +15799,12 @@ self: super: with self; {
 
   sipyco = callPackage ../development/python-modules/sipyco { };
 
-  sirius = toPythonModule (pkgs.sirius.override {
-    enablePython = true;
-    pythonPackages = self;
-  });
+  sirius = toPythonModule (
+    pkgs.sirius.override {
+      enablePython = true;
+      pythonPackages = self;
+    }
+  );
 
   sismic = callPackage ../development/python-modules/sismic { };
 
@@ -15205,7 +15866,12 @@ self: super: with self; {
 
   sleepyq = callPackage ../development/python-modules/sleepyq { };
 
-  sleqp = toPythonModule (pkgs.sleqp.override { pythonSupport = true; python3Packages = self; });
+  sleqp = toPythonModule (
+    pkgs.sleqp.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   slicedimage = callPackage ../development/python-modules/slicedimage { };
 
@@ -15265,29 +15931,49 @@ self: super: with self; {
 
   smtpdfix = callPackage ../development/python-modules/smtpdfix { };
 
-  snack = toPythonModule (pkgs.newt.override {
-    inherit (self) python;
-  });
+  snack = toPythonModule (
+    pkgs.newt.override {
+      inherit (self) python;
+    }
+  );
 
-  snakemake = toPythonModule (pkgs.snakemake.override {
-    python3Packages = self;
-  });
+  snakemake = toPythonModule (
+    pkgs.snakemake.override {
+      python3Packages = self;
+    }
+  );
 
-  snakemake-executor-plugin-cluster-generic = callPackage ../development/python-modules/snakemake-executor-plugin-cluster-generic { };
+  snakemake-executor-plugin-cluster-generic =
+    callPackage ../development/python-modules/snakemake-executor-plugin-cluster-generic
+      { };
 
-  snakemake-interface-common = callPackage ../development/python-modules/snakemake-interface-common { };
+  snakemake-interface-common =
+    callPackage ../development/python-modules/snakemake-interface-common
+      { };
 
-  snakemake-interface-executor-plugins = callPackage ../development/python-modules/snakemake-interface-executor-plugins { };
+  snakemake-interface-executor-plugins =
+    callPackage ../development/python-modules/snakemake-interface-executor-plugins
+      { };
 
-  snakemake-interface-report-plugins = callPackage ../development/python-modules/snakemake-interface-report-plugins { };
+  snakemake-interface-report-plugins =
+    callPackage ../development/python-modules/snakemake-interface-report-plugins
+      { };
 
-  snakemake-interface-storage-plugins = callPackage ../development/python-modules/snakemake-interface-storage-plugins { };
+  snakemake-interface-storage-plugins =
+    callPackage ../development/python-modules/snakemake-interface-storage-plugins
+      { };
 
-  snakemake-storage-plugin-fs = callPackage ../development/python-modules/snakemake-storage-plugin-fs { };
+  snakemake-storage-plugin-fs =
+    callPackage ../development/python-modules/snakemake-storage-plugin-fs
+      { };
 
-  snakemake-storage-plugin-s3 = callPackage ../development/python-modules/snakemake-storage-plugin-s3 { };
+  snakemake-storage-plugin-s3 =
+    callPackage ../development/python-modules/snakemake-storage-plugin-s3
+      { };
 
-  snakemake-storage-plugin-xrootd = callPackage ../development/python-modules/snakemake-storage-plugin-xrootd { };
+  snakemake-storage-plugin-xrootd =
+    callPackage ../development/python-modules/snakemake-storage-plugin-xrootd
+      { };
 
   snakebite = callPackage ../development/python-modules/snakebite { };
 
@@ -15309,7 +15995,9 @@ self: super: with self; {
 
   snowballstemmer = callPackage ../development/python-modules/snowballstemmer { };
 
-  snowflake-connector-python = callPackage ../development/python-modules/snowflake-connector-python { };
+  snowflake-connector-python =
+    callPackage ../development/python-modules/snowflake-connector-python
+      { };
 
   snowflake-sqlalchemy = callPackage ../development/python-modules/snowflake-sqlalchemy { };
 
@@ -15319,15 +16007,19 @@ self: super: with self; {
 
   snuggs = callPackage ../development/python-modules/snuggs { };
 
-  soapysdr = toPythonModule (pkgs.soapysdr.override {
-    inherit (self) python;
-    usePython = true;
-  });
+  soapysdr = toPythonModule (
+    pkgs.soapysdr.override {
+      inherit (self) python;
+      usePython = true;
+    }
+  );
 
-  soapysdr-with-plugins = toPythonModule (pkgs.soapysdr-with-plugins.override {
-    inherit (self) python;
-    usePython = true;
-  });
+  soapysdr-with-plugins = toPythonModule (
+    pkgs.soapysdr-with-plugins.override {
+      inherit (self) python;
+      usePython = true;
+    }
+  );
 
   socketio-client = callPackage ../development/python-modules/socketio-client { };
 
@@ -15337,7 +16029,7 @@ self: super: with self; {
 
   socialscan = callPackage ../development/python-modules/socialscan { };
 
-  socid-extractor =  callPackage ../development/python-modules/socid-extractor { };
+  socid-extractor = callPackage ../development/python-modules/socid-extractor { };
 
   sockio = callPackage ../development/python-modules/sockio { };
 
@@ -15361,7 +16053,9 @@ self: super: with self; {
 
   solidpython2 = callPackage ../development/python-modules/solidpython2 { };
 
-  solo-python = disabledIf (!pythonAtLeast "3.6") (callPackage ../development/python-modules/solo-python { });
+  solo-python = disabledIf (!pythonAtLeast "3.6") (
+    callPackage ../development/python-modules/solo-python { }
+  );
 
   somajo = callPackage ../development/python-modules/somajo { };
 
@@ -15412,7 +16106,9 @@ self: super: with self; {
 
   spacy-alignments = callPackage ../development/python-modules/spacy-alignments { };
 
-  spacy-curated-transformers = callPackage ../development/python-modules/spacy-curated-transformers { };
+  spacy-curated-transformers =
+    callPackage ../development/python-modules/spacy-curated-transformers
+      { };
 
   spacy-legacy = callPackage ../development/python-modules/spacy/legacy.nix { };
 
@@ -15421,7 +16117,7 @@ self: super: with self; {
   spacy-lookups-data = callPackage ../development/python-modules/spacy/lookups-data.nix { };
 
   spacy-models = callPackage ../development/python-modules/spacy/models.nix {
-      inherit (pkgs) jq;
+    inherit (pkgs) jq;
   };
 
   spacy-pkuseg = callPackage ../development/python-modules/spacy-pkuseg { };
@@ -15542,7 +16238,9 @@ self: super: with self; {
 
   sphinxcontrib-blockdiag = callPackage ../development/python-modules/sphinxcontrib-blockdiag { };
 
-  sphinxcontrib-confluencebuilder = callPackage ../development/python-modules/sphinxcontrib-confluencebuilder { };
+  sphinxcontrib-confluencebuilder =
+    callPackage ../development/python-modules/sphinxcontrib-confluencebuilder
+      { };
 
   sphinxcontrib-devhelp = callPackage ../development/python-modules/sphinxcontrib-devhelp { };
 
@@ -15570,7 +16268,9 @@ self: super: with self; {
 
   sphinxcontrib-log-cabinet = callPackage ../development/python-modules/sphinxcontrib-log-cabinet { };
 
-  sphinxcontrib-moderncmakedomain = callPackage ../development/python-modules/sphinxcontrib-moderncmakedomain { };
+  sphinxcontrib-moderncmakedomain =
+    callPackage ../development/python-modules/sphinxcontrib-moderncmakedomain
+      { };
 
   sphinxcontrib-nwdiag = callPackage ../development/python-modules/sphinxcontrib-nwdiag { };
 
@@ -15582,11 +16282,15 @@ self: super: with self; {
     inherit (pkgs) plantuml;
   };
 
-  sphinxcontrib-programoutput = callPackage ../development/python-modules/sphinxcontrib-programoutput { };
+  sphinxcontrib-programoutput =
+    callPackage ../development/python-modules/sphinxcontrib-programoutput
+      { };
 
   sphinxcontrib-qthelp = callPackage ../development/python-modules/sphinxcontrib-qthelp { };
 
-  sphinxcontrib-serializinghtml = callPackage ../development/python-modules/sphinxcontrib-serializinghtml { };
+  sphinxcontrib-serializinghtml =
+    callPackage ../development/python-modules/sphinxcontrib-serializinghtml
+      { };
 
   sphinxcontrib-seqdiag = callPackage ../development/python-modules/sphinxcontrib-seqdiag { };
 
@@ -15692,9 +16396,9 @@ self: super: with self; {
 
   sqlbag = callPackage ../development/python-modules/sqlbag { };
 
-  sqlcipher3 = callPackage ../development/python-modules/sqlcipher3 {};
-  sqlcipher3-binary = callPackage ../development/python-modules/sqlcipher3-binary {};
-  sqlcipher3-wheels = callPackage ../development/python-modules/sqlcipher3-wheels {};
+  sqlcipher3 = callPackage ../development/python-modules/sqlcipher3 { };
+  sqlcipher3-binary = callPackage ../development/python-modules/sqlcipher3-binary { };
+  sqlcipher3-wheels = callPackage ../development/python-modules/sqlcipher3-wheels { };
 
   sqlfmt = callPackage ../development/python-modules/sqlfmt { };
 
@@ -15840,15 +16544,26 @@ self: super: with self; {
 
   stm32loader = callPackage ../development/python-modules/stm32loader { };
 
-  standard-aifc = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-aifc { } else null;
+  standard-aifc =
+    if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-aifc { } else null;
 
-  standard-chunk = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-chunk { } else null;
+  standard-chunk =
+    if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-chunk { } else null;
 
-  standard-imghdr = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-imghdr { } else null;
+  standard-imghdr =
+    if pythonAtLeast "3.13" then
+      callPackage ../development/python-modules/standard-imghdr { }
+    else
+      null;
 
-  standard-pipes = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-pipes { } else null;
+  standard-pipes =
+    if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-pipes { } else null;
 
-  standard-telnetlib = if pythonAtLeast "3.13" then callPackage ../development/python-modules/standard-telnetlib { } else null;
+  standard-telnetlib =
+    if pythonAtLeast "3.13" then
+      callPackage ../development/python-modules/standard-telnetlib { }
+    else
+      null;
 
   stone = callPackage ../development/python-modules/stone { };
 
@@ -15860,9 +16575,11 @@ self: super: with self; {
 
   stop-words = callPackage ../development/python-modules/stop-words { };
 
-  stp = toPythonModule (pkgs.stp.override {
-    python3 = self.python;
-  });
+  stp = toPythonModule (
+    pkgs.stp.override {
+      python3 = self.python;
+    }
+  );
 
   stransi = callPackage ../development/python-modules/stransi { };
 
@@ -15878,7 +16595,9 @@ self: super: with self; {
 
   strct = callPackage ../development/python-modules/strct { };
 
-  streamcontroller-plugin-tools = callPackage ../development/python-modules/streamcontroller-plugin-tools { };
+  streamcontroller-plugin-tools =
+    callPackage ../development/python-modules/streamcontroller-plugin-tools
+      { };
 
   streamdeck = callPackage ../development/python-modules/streamdeck { };
 
@@ -15890,7 +16609,7 @@ self: super: with self; {
 
   streamz = callPackage ../development/python-modules/streamz { };
 
-  strenum =  callPackage ../development/python-modules/strenum { };
+  strenum = callPackage ../development/python-modules/strenum { };
 
   strict-rfc3339 = callPackage ../development/python-modules/strict-rfc3339 { };
 
@@ -16038,10 +16757,12 @@ self: super: with self; {
 
   syncer = callPackage ../development/python-modules/syncer { };
 
-  syndication-domination = toPythonModule (pkgs.syndication-domination.override {
-    enablePython = true;
-    python3Packages = self;
-  });
+  syndication-domination = toPythonModule (
+    pkgs.syndication-domination.override {
+      enablePython = true;
+      python3Packages = self;
+    }
+  );
 
   synergy = callPackage ../development/python-modules/synergy { };
 
@@ -16081,10 +16802,12 @@ self: super: with self; {
 
   tabview = callPackage ../development/python-modules/tabview { };
 
-  taco = toPythonModule (pkgs.taco.override {
-    inherit (self) python;
-    enablePython = true;
-  });
+  taco = toPythonModule (
+    pkgs.taco.override {
+      inherit (self) python;
+      enablePython = true;
+    }
+  );
 
   tadasets = callPackage ../development/python-modules/tadasets { };
 
@@ -16116,6 +16839,8 @@ self: super: with self; {
 
   tatsu-lts = callPackage ../development/python-modules/tatsu-lts { };
 
+  tavily-python = callPackage ../development/python-modules/tavily-python { };
+
   taxi = callPackage ../development/python-modules/taxi { };
 
   taxii2-client = callPackage ../development/python-modules/taxii2-client { };
@@ -16150,7 +16875,9 @@ self: super: with self; {
     inherit (pkgs) openssl;
   };
 
-  telethon-session-sqlalchemy = callPackage ../development/python-modules/telethon-session-sqlalchemy { };
+  telethon-session-sqlalchemy =
+    callPackage ../development/python-modules/telethon-session-sqlalchemy
+      { };
 
   teletype = callPackage ../development/python-modules/teletype { };
 
@@ -16180,7 +16907,9 @@ self: super: with self; {
 
   tensorboard-data-server = callPackage ../development/python-modules/tensorboard-data-server { };
 
-  tensorboard-plugin-profile = callPackage ../development/python-modules/tensorboard-plugin-profile { };
+  tensorboard-plugin-profile =
+    callPackage ../development/python-modules/tensorboard-plugin-profile
+      { };
 
   tensorboard-plugin-wit = callPackage ../development/python-modules/tensorboard-plugin-wit { };
 
@@ -16196,75 +16925,78 @@ self: super: with self; {
     cudaPackages = pkgs.cudaPackages_12;
   };
 
-  tensorflow-build = let
-    compat = rec {
-      protobufTF = pkgs.protobuf_21.override {
-        abseil-cpp = pkgs.abseil-cpp_202301;
-      };
-      # https://www.tensorflow.org/install/source#gpu
-      cudaPackagesTF = pkgs.cudaPackages_11;
-      grpcTF = (pkgs.grpc.overrideAttrs (
-        oldAttrs: rec {
-          # nvcc fails on recent grpc versions, so we use the latest patch level
-          #  of the grpc version bundled by upstream tensorflow to allow CUDA
-          #  support
-          version = "1.27.3";
-          src = pkgs.fetchFromGitHub {
-            owner = "grpc";
-            repo = "grpc";
-            rev = "v${version}";
-            hash = "sha256-PpiOT4ZJe1uMp5j+ReQulC9jpT0xoR2sAl6vRYKA0AA=";
-            fetchSubmodules = true;
-          };
-          patches = [ ];
-          postPatch = ''
-            sed -i "s/-std=c++11/-std=c++17/" CMakeLists.txt
-            echo "set(CMAKE_CXX_STANDARD 17)" >> CMakeLists.txt
-          '';
-        })
-      ).override {
-        protobuf = protobufTF;
-      };
-      protobuf-pythonTF = self.protobuf4.override {
-        protobuf = protobufTF;
-      };
-      grpcioTF = self.grpcio.override {
-        protobuf = protobufTF;
-      };
-      tensorboard-plugin-profileTF = self.tensorboard-plugin-profile.override {
-        protobuf = protobuf-pythonTF;
-      };
-      tensorboardTF = self.tensorboard.override {
-        grpcio = grpcioTF;
-        protobuf = protobuf-pythonTF;
-        tensorboard-plugin-profile = tensorboard-plugin-profileTF;
+  tensorflow-build =
+    let
+      compat = rec {
+        protobufTF = pkgs.protobuf_21.override {
+          abseil-cpp = pkgs.abseil-cpp_202301;
+        };
+        # https://www.tensorflow.org/install/source#gpu
+        cudaPackagesTF = pkgs.cudaPackages_11;
+        grpcTF =
+          (pkgs.grpc.overrideAttrs (oldAttrs: rec {
+            # nvcc fails on recent grpc versions, so we use the latest patch level
+            #  of the grpc version bundled by upstream tensorflow to allow CUDA
+            #  support
+            version = "1.27.3";
+            src = pkgs.fetchFromGitHub {
+              owner = "grpc";
+              repo = "grpc";
+              rev = "v${version}";
+              hash = "sha256-PpiOT4ZJe1uMp5j+ReQulC9jpT0xoR2sAl6vRYKA0AA=";
+              fetchSubmodules = true;
+            };
+            patches = [ ];
+            postPatch = ''
+              sed -i "s/-std=c++11/-std=c++17/" CMakeLists.txt
+              echo "set(CMAKE_CXX_STANDARD 17)" >> CMakeLists.txt
+            '';
+          })).override
+            {
+              protobuf = protobufTF;
+            };
+        protobuf-pythonTF = self.protobuf4.override {
+          protobuf = protobufTF;
+        };
+        grpcioTF = self.grpcio.override {
+          protobuf = protobufTF;
+        };
+        tensorboard-plugin-profileTF = self.tensorboard-plugin-profile.override {
+          protobuf = protobuf-pythonTF;
+        };
+        tensorboardTF = self.tensorboard.override {
+          grpcio = grpcioTF;
+          protobuf = protobuf-pythonTF;
+          tensorboard-plugin-profile = tensorboard-plugin-profileTF;
+        };
       };
+    in
+    callPackage ../development/python-modules/tensorflow {
+      inherit (pkgs.config) cudaSupport;
+      inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
+      flatbuffers-core = pkgs.flatbuffers;
+      flatbuffers-python = self.flatbuffers;
+      cudaPackages = compat.cudaPackagesTF;
+      protobuf-core = compat.protobufTF;
+      protobuf-python = compat.protobuf-pythonTF;
+      grpc = compat.grpcTF;
+      grpcio = compat.grpcioTF;
+      tensorboard = compat.tensorboardTF;
+      abseil-cpp = pkgs.abseil-cpp_202301;
+
+      # Tensorflow 2.13 doesn't support gcc13:
+      # https://github.com/tensorflow/tensorflow/issues/61289
+      #
+      # We use the nixpkgs' default libstdc++ to stay compatible with other
+      # python modules
+      stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;
     };
-  in
-  callPackage ../development/python-modules/tensorflow {
-    inherit (pkgs.config) cudaSupport;
-    inherit (pkgs.darwin.apple_sdk.frameworks) Foundation Security;
-    flatbuffers-core = pkgs.flatbuffers;
-    flatbuffers-python = self.flatbuffers;
-    cudaPackages = compat.cudaPackagesTF;
-    protobuf-core = compat.protobufTF;
-    protobuf-python = compat.protobuf-pythonTF;
-    grpc = compat.grpcTF;
-    grpcio = compat.grpcioTF;
-    tensorboard = compat.tensorboardTF;
-    abseil-cpp = pkgs.abseil-cpp_202301;
-
-    # Tensorflow 2.13 doesn't support gcc13:
-    # https://github.com/tensorflow/tensorflow/issues/61289
-    #
-    # We use the nixpkgs' default libstdc++ to stay compatible with other
-    # python modules
-    stdenv = pkgs.stdenvAdapters.useLibsFrom stdenv pkgs.gcc12Stdenv;
-  };
 
   tensorflow-datasets = callPackage ../development/python-modules/tensorflow-datasets { };
 
-  tensorflow-estimator-bin = callPackage ../development/python-modules/tensorflow-estimator/bin.nix { };
+  tensorflow-estimator-bin =
+    callPackage ../development/python-modules/tensorflow-estimator/bin.nix
+      { };
 
   tensorflow-metadata = callPackage ../development/python-modules/tensorflow-metadata { };
 
@@ -16282,7 +17014,9 @@ self: super: with self; {
 
   tensorly = callPackage ../development/python-modules/tensorly { };
 
-  tensorrt = callPackage ../development/python-modules/tensorrt { cudaPackages = pkgs.cudaPackages_11; };
+  tensorrt = callPackage ../development/python-modules/tensorrt {
+    cudaPackages = pkgs.cudaPackages_11;
+  };
 
   tensorstore = callPackage ../development/python-modules/tensorstore { };
 
@@ -16352,7 +17086,9 @@ self: super: with self; {
 
   textual-slider = callPackage ../development/python-modules/textual-slider { };
 
-  textual-universal-directorytree = callPackage ../development/python-modules/textual-universal-directorytree { };
+  textual-universal-directorytree =
+    callPackage ../development/python-modules/textual-universal-directorytree
+      { };
 
   textualeffects = callPackage ../development/python-modules/textualeffects { };
 
@@ -16415,7 +17151,12 @@ self: super: with self; {
   thespian = callPackage ../development/python-modules/thespian { };
 
   thinc = callPackage ../development/python-modules/thinc {
-    inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate CoreFoundation CoreGraphics CoreVideo;
+    inherit (pkgs.darwin.apple_sdk.frameworks)
+      Accelerate
+      CoreFoundation
+      CoreGraphics
+      CoreVideo
+      ;
   };
 
   thinqconnect = callPackage ../development/python-modules/thinqconnect { };
@@ -16496,11 +17237,13 @@ self: super: with self; {
 
   timy = callPackage ../development/python-modules/timy { };
 
-  tiny-cuda-nn = toPythonModule (pkgs.tiny-cuda-nn.override {
-    cudaPackages = self.torch.cudaPackages;
-    python3Packages = self;
-    pythonSupport = true;
-  });
+  tiny-cuda-nn = toPythonModule (
+    pkgs.tiny-cuda-nn.override {
+      cudaPackages = self.torch.cudaPackages;
+      python3Packages = self;
+      pythonSupport = true;
+    }
+  );
 
   tiny-proxy = callPackage ../development/python-modules/tiny-proxy { };
 
@@ -16703,9 +17446,9 @@ self: super: with self; {
 
   trafilatura = callPackage ../development/python-modules/trafilatura { };
 
-  trailrunner = callPackage ../development/python-modules/trailrunner {};
+  trailrunner = callPackage ../development/python-modules/trailrunner { };
 
-  trainer = callPackage ../development/python-modules/trainer {};
+  trainer = callPackage ../development/python-modules/trainer { };
 
   traitlets = callPackage ../development/python-modules/traitlets { };
 
@@ -16803,7 +17546,12 @@ self: super: with self; {
 
   tritonclient = callPackage ../development/python-modules/tritonclient { };
 
-  trlib = toPythonModule (pkgs.trlib.override { pythonSupport = true; python3Packages = self;});
+  trlib = toPythonModule (
+    pkgs.trlib.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   troposphere = callPackage ../development/python-modules/troposphere { };
 
@@ -16827,10 +17575,12 @@ self: super: with self; {
 
   tsfresh = callPackage ../development/python-modules/tsfresh { };
 
-  tsid = toPythonModule (pkgs.tsid.override {
-    pythonSupport = true;
-    python3Packages = self;
-  });
+  tsid = toPythonModule (
+    pkgs.tsid.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
 
   tskit = callPackage ../development/python-modules/tskit { };
 
@@ -17648,7 +18398,7 @@ self: super: with self; {
 
     types-aiobotocore-xray
 
-  ;
+    ;
 
   types-appdirs = callPackage ../development/python-modules/types-appdirs { };
 
@@ -18012,7 +18762,9 @@ self: super: with self; {
 
   vacuum-map-parser-base = callPackage ../development/python-modules/vacuum-map-parser-base { };
 
-  vacuum-map-parser-roborock = callPackage ../development/python-modules/vacuum-map-parser-roborock { };
+  vacuum-map-parser-roborock =
+    callPackage ../development/python-modules/vacuum-map-parser-roborock
+      { };
 
   validate-email = callPackage ../development/python-modules/validate-email { };
 
@@ -18094,9 +18846,11 @@ self: super: with self; {
 
   vidstab = callPackage ../development/python-modules/vidstab { };
 
-  viennarna = toPythonModule (pkgs.viennarna.override {
-    python3 = self.python;
-  });
+  viennarna = toPythonModule (
+    pkgs.viennarna.override {
+      python3 = self.python;
+    }
+  );
 
   viewstate = callPackage ../development/python-modules/viewstate { };
 
@@ -18178,10 +18932,12 @@ self: super: with self; {
 
   vtjp = callPackage ../development/python-modules/vtjp { };
 
-  vtk = toPythonModule (pkgs.vtk_9.override {
-    inherit python;
-    enablePython = true;
-  });
+  vtk = toPythonModule (
+    pkgs.vtk_9.override {
+      inherit python;
+      enablePython = true;
+    }
+  );
 
   vttlib = callPackage ../development/python-modules/vttlib { };
 
@@ -18248,7 +19004,12 @@ self: super: with self; {
   wasserstein = callPackage ../development/python-modules/wasserstein { };
 
   wasmerPackages = pkgs.recurseIntoAttrs (callPackage ../development/python-modules/wasmer { });
-  inherit (self.wasmerPackages) wasmer wasmer-compiler-cranelift wasmer-compiler-llvm wasmer-compiler-singlepass;
+  inherit (self.wasmerPackages)
+    wasmer
+    wasmer-compiler-cranelift
+    wasmer-compiler-llvm
+    wasmer-compiler-singlepass
+    ;
 
   wat = callPackage ../development/python-modules/wat { };
 
@@ -18274,7 +19035,7 @@ self: super: with self; {
 
   wavinsentio = callPackage ../development/python-modules/wavinsentio { };
 
-  waybackpy = callPackage ../development/python-modules/waybackpy {};
+  waybackpy = callPackage ../development/python-modules/waybackpy { };
 
   wazeroutecalculator = callPackage ../development/python-modules/wazeroutecalculator { };
 
@@ -18354,7 +19115,7 @@ self: super: with self; {
 
   weconnect-mqtt = callPackage ../development/python-modules/weconnect-mqtt { };
 
-  weheat =  callPackage ../development/python-modules/weheat { };
+  weheat = callPackage ../development/python-modules/weheat { };
 
   werkzeug = callPackage ../development/python-modules/werkzeug { };
 
@@ -18540,9 +19301,11 @@ self: super: with self; {
     inherit (pkgs) graphviz;
   };
 
-  xen = toPythonModule (pkgs.xen.override {
-    python3Packages = self;
-  });
+  xen = toPythonModule (
+    pkgs.xen.override {
+      python3Packages = self;
+    }
+  );
 
   xformers = callPackage ../development/python-modules/xformers { };
 
@@ -18585,7 +19348,13 @@ self: super: with self; {
   xmlschema = callPackage ../development/python-modules/xmlschema { };
 
   xmlsec = callPackage ../development/python-modules/xmlsec {
-    inherit (pkgs) libxslt libxml2 libtool pkg-config xmlsec;
+    inherit (pkgs)
+      libxslt
+      libxml2
+      libtool
+      pkg-config
+      xmlsec
+      ;
   };
 
   xmltodict = callPackage ../development/python-modules/xmltodict { };
@@ -18626,7 +19395,9 @@ self: super: with self; {
 
   xstatic-jquery = callPackage ../development/python-modules/xstatic-jquery { };
 
-  xstatic-jquery-file-upload = callPackage ../development/python-modules/xstatic-jquery-file-upload { };
+  xstatic-jquery-file-upload =
+    callPackage ../development/python-modules/xstatic-jquery-file-upload
+      { };
 
   xstatic-jquery-ui = callPackage ../development/python-modules/xstatic-jquery-ui { };
 
@@ -18634,7 +19405,7 @@ self: super: with self; {
 
   xtensor-python = callPackage ../development/python-modules/xtensor-python { };
 
-  xvfbwrapper = callPackage ../development/python-modules/xvfbwrapper {};
+  xvfbwrapper = callPackage ../development/python-modules/xvfbwrapper { };
 
   xxhash = callPackage ../development/python-modules/xxhash { };
 
@@ -18704,9 +19475,11 @@ self: super: with self; {
 
   yolink-api = callPackage ../development/python-modules/yolink-api { };
 
-  yosys = toPythonModule (pkgs.yosys.override {
-    python3 = python;
-  });
+  yosys = toPythonModule (
+    pkgs.yosys.override {
+      python3 = python;
+    }
+  );
 
   yoto-api = callPackage ../development/python-modules/yoto-api { };
 
@@ -18726,13 +19499,17 @@ self: super: with self; {
 
   yoyo-migrations = callPackage ../development/python-modules/yoyo-migrations { };
 
-  yt-dlp = toPythonModule (pkgs.yt-dlp.override {
-    python3Packages = self;
-  });
+  yt-dlp = toPythonModule (
+    pkgs.yt-dlp.override {
+      python3Packages = self;
+    }
+  );
 
-  yt-dlp-light = toPythonModule (pkgs.yt-dlp-light.override {
-    python3Packages = self;
-  });
+  yt-dlp-light = toPythonModule (
+    pkgs.yt-dlp-light.override {
+      python3Packages = self;
+    }
+  );
 
   yt-dlp-dearrow = callPackage ../development/python-modules/yt-dlp-dearrow { };
 
@@ -18760,11 +19537,15 @@ self: super: with self; {
 
   z3c-checkversions = callPackage ../development/python-modules/z3c-checkversions { };
 
-  z3-solver = (toPythonModule ((pkgs.z3.override {
-    inherit python;
-  }).overrideAttrs (_: {
-    pname = "z3-solver";
-  }))).python;
+  z3-solver =
+    (toPythonModule (
+      (pkgs.z3.override {
+        inherit python;
+      }).overrideAttrs
+        (_: {
+          pname = "z3-solver";
+        })
+    )).python;
 
   zabbix-utils = callPackage ../development/python-modules/zabbix-utils { };
 
@@ -18786,15 +19567,21 @@ self: super: with self; {
 
   zebrafy = callPackage ../development/python-modules/zebrafy { };
 
-  zeek = (toPythonModule (pkgs.zeek.broker.override {
-    python3 = python;
-  })).py;
+  zeek =
+    (toPythonModule (
+      pkgs.zeek.broker.override {
+        python3 = python;
+      }
+    )).py;
 
   zeep = callPackage ../development/python-modules/zeep { };
 
-  zeitgeist = (toPythonModule (pkgs.zeitgeist.override {
-    python3 = python;
-  })).py;
+  zeitgeist =
+    (toPythonModule (
+      pkgs.zeitgeist.override {
+        python3 = python;
+      }
+    )).py;
 
   zenoh = callPackage ../development/python-modules/zenoh { };
 
