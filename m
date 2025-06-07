From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kagiapi: init at 0.2.1-unstable-2025-04-18
Date: Sat, 07 Jun 2025 16:00:35 +0000
Message-ID: <414783.patch.9567cd118141@nixpkgs.nixlore.dev>
In-Reply-To: <414783@nixpkgs.nixlore.dev>
References: <414783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414783/commits/9567cd118141040f20b8ef27cce4e07f1550400d
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kagiapi/default.nix        | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/kagiapi/default.nix

diff --git a/pkgs/development/python-modules/kagiapi/default.nix b/pkgs/development/python-modules/kagiapi/default.nix
new file mode 100644
index 000000000000..d3319c17b33b
--- /dev/null
+++ b/pkgs/development/python-modules/kagiapi/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  wheel,
+  requests,
+  typing-extensions,
+}:
+
+buildPythonPackage rec {
+  pname = "kagiapi";
+  version = "0.2.1-unstable-2025-04-18";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kagisearch";
+    repo = "kagiapi";
+    rev = "53176fbd98cf880105b901dea9a1a8e623f25e1b";
+    sha256 = "sha256-Z0JFwQlG672lehogam8GyIcELCaoxBD0w4tkNBMjxQ8=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    requests
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [
+    "kagiapi"
+  ];
+
+  meta = {
+    description = "Python package for Kagi Search API";
+    homepage = "https://github.com/kagisearch/kagiapi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ etwas ];
+    mainProgram = "kagiapi";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0fa2df7e9269..f67097aaeab5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7704,6 +7704,8 @@ self: super: with self; {
 
   kaggle = callPackage ../development/python-modules/kaggle { };
 
+  kagiapi = callPackage ../development/python-modules/kagiapi { };
+
   kahip = toPythonModule (
     pkgs.kahip.override {
       pythonSupport = true;
