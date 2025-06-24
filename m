From: "Rajwol Chapagain" <rajwolchapagain@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.google-adk: init at 1.4.2
Date: Tue, 24 Jun 2025 16:27:42 +0000
Message-ID: <419611.patch.ef1cb7364e97@nixpkgs.nixlore.dev>
In-Reply-To: <419611@nixpkgs.nixlore.dev>
References: <419611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419611/commits/ef1cb7364e97e1796f5726edc40271f144fd5ea4
X-GitHub-Login: RajwolChapagain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Introduces the google-adk python3 module for building AI agents using python.
---
 .../python-modules/google-adk/default.nix     | 117 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 119 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-adk/default.nix

diff --git a/pkgs/development/python-modules/google-adk/default.nix b/pkgs/development/python-modules/google-adk/default.nix
new file mode 100644
index 000000000000..b70f6dc6e575
--- /dev/null
+++ b/pkgs/development/python-modules/google-adk/default.nix
@@ -0,0 +1,117 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  pythonRelaxDepsHook,
+  fetchFromGitHub,
+
+  # build tools
+  flit-core,
+  setuptools,
+
+  # dependencies
+  authlib,
+  click,
+  fastapi,
+  docstring-parser,
+  google-api-core,
+  google-api-python-client,
+  google-auth,
+  google-cloud-aiplatform,
+  google-cloud-bigquery,
+  google-cloud-resource-manager,
+  google-cloud-secret-manager,
+  google-cloud-speech,
+  google-cloud-storage_2_19,
+  google-genai,
+  graphviz,
+  mcp,
+  opentelemetry-api,
+  opentelemetry-exporter-gcp-trace,
+  opentelemetry-sdk,
+  protobuf,
+  proto-plus,
+  pydantic,
+  python-dotenv,
+  pyyaml,
+  requests,
+  shapely,
+  sqlalchemy,
+  starlette,
+  typing-extensions,
+  tzlocal,
+  uvicorn,
+}:
+
+buildPythonPackage rec {
+  pname = "google-adk";
+  version = "1.4.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  build-system = [
+    flit-core
+    setuptools
+  ];
+
+  src = fetchFromGitHub {
+    owner = "google";
+    repo = "adk-python";
+    tag = "v${version}";
+    hash = "sha256-IY+NJVEdn47UPuOM9KtVpnY4EtOJxaZ362qq9srlOzM=";
+  };
+
+  dependencies = [
+    authlib
+    click
+    fastapi
+    docstring-parser
+    google-api-core
+    google-api-python-client
+    google-auth
+    google-cloud-aiplatform
+    google-cloud-bigquery
+    google-cloud-resource-manager
+    google-cloud-secret-manager
+    google-cloud-speech
+    google-cloud-storage_2_19
+    google-genai
+    graphviz
+    mcp
+    opentelemetry-api
+    opentelemetry-exporter-gcp-trace
+    opentelemetry-sdk
+    protobuf
+    proto-plus
+    pydantic
+    python-dotenv
+    pyyaml
+    requests
+    shapely
+    sqlalchemy
+    starlette
+    typing-extensions
+    tzlocal
+    uvicorn
+  ];
+
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [
+    # project.toml lists requests 2.32.4 as required.
+    # But nixpkgs-master only has requests 2.32.3 at the time of writing.
+    "requests"
+  ];
+
+  pythonImportsCheck = [ "google.adk" ];
+
+  meta = with lib; {
+    description = "An open-source, Python toolkit for building, evaluating, and deploying sophisticated AI agents.";
+    homepage = "https://github.com/google/adk-python";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ RajwolChapagain ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 32cfe22ec100..d9f3b47bbaf7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5838,6 +5838,8 @@ self: super: with self; {
 
   google = callPackage ../development/python-modules/google { };
 
+  google-adk = callPackage ../development/python-modules/google-adk { };
+
   google-ai-generativelanguage =
     callPackage ../development/python-modules/google-ai-generativelanguage
       { };
