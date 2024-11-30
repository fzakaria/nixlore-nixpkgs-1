From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.msticpy: init at 2.14.0
Date: Sat, 30 Nov 2024 12:19:39 +0000
Message-ID: <360391.patch.7c5423a666f9@nixpkgs.nixlore.dev>
In-Reply-To: <360391@nixpkgs.nixlore.dev>
References: <360391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360391/commits/7c5423a666f990637aa42a15862458204784ff85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Microsoft Threat Intelligence Security Tools

https://github.com/microsoft/msticpy
---
 .../python-modules/msticpy/default.nix        | 122 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 124 insertions(+)
 create mode 100644 pkgs/development/python-modules/msticpy/default.nix

diff --git a/pkgs/development/python-modules/msticpy/default.nix b/pkgs/development/python-modules/msticpy/default.nix
new file mode 100644
index 000000000000..737a54b83f26
--- /dev/null
+++ b/pkgs/development/python-modules/msticpy/default.nix
@@ -0,0 +1,122 @@
+{
+  lib,
+  attrs,
+  azure-common,
+  azure-core,
+  azure-identity,
+  azure-keyvault-secrets,
+  azure-kusto-data,
+  azure-mgmt-keyvault,
+  azure-mgmt-subscription,
+  azure-monitor-query,
+  beautifulsoup4,
+  bokeh,
+  buildPythonPackage,
+  cache,
+  cryptography,
+  deprecated,
+  dnspython,
+  fetchFromGitHub,
+  folium,
+  geoip2,
+  html5lib,
+  httpx,
+  importlib-resources,
+  ipython,
+  ipywidgets,
+  keyring,
+  lxml,
+  markdown,
+  msal-extensions,
+  msal,
+  msrest,
+  msrestazure,
+  nest-asyncio,
+  networkx,
+  packaging,
+  pandas,
+  pydantic,
+  pygments,
+  pyjwt,
+  pythonOlder,
+  pyyaml,
+  setuptools,
+  tldextract,
+  tqdm,
+  typing-extensions,
+  urllib3,
+}:
+
+buildPythonPackage rec {
+  pname = "msticpy";
+  version = "2.14.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "msticpy";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9qTcXcgUxjSLbsWT7O9ilYuRRPPyN0v9NzUkbd4cIn0=";
+  };
+
+  pythonRelaxDeps = [ "bokeh" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    attrs
+    azure-common
+    azure-core
+    azure-identity
+    azure-keyvault-secrets
+    azure-kusto-data
+    azure-mgmt-keyvault
+    azure-mgmt-subscription
+    azure-monitor-query
+    beautifulsoup4
+    bokeh
+    cryptography
+    deprecated
+    dnspython
+    folium
+    geoip2
+    html5lib
+    httpx
+    importlib-resources
+    ipython
+    ipywidgets
+    keyring
+    lxml
+    msal
+    msal-extensions
+    msrest
+    msrestazure
+    nest-asyncio
+    networkx
+    packaging
+    pandas
+    pydantic
+    pygments
+    pyjwt
+    pyyaml
+    tldextract
+    tqdm
+    typing-extensions
+    urllib3
+  ];
+
+  # Test requires network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "msticpy" ];
+
+  meta = {
+    description = "Microsoft Threat Intelligence Security Tools";
+    homepage = "https://github.com/microsoft/msticpy";
+    changelog = "https://github.com/microsoft/msticpy/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e3a86b7e7a0e..ff07eb3d8e42 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8443,6 +8443,8 @@ self: super: with self; {
 
   mss = callPackage ../development/python-modules/mss { };
 
+  msticpy = callPackage ../development/python-modules/msticpy { };
+
   msrestazure = callPackage ../development/python-modules/msrestazure { };
 
   msrest = callPackage ../development/python-modules/msrest { };
