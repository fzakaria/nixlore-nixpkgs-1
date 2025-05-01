From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.arsenic-swagger: init at 0.1.9
Date: Thu, 01 May 2025 20:43:22 +0000
Message-ID: <403435.patch.16cc7a3a86d1@nixpkgs.nixlore.dev>
In-Reply-To: <403435@nixpkgs.nixlore.dev>
References: <403435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403435/commits/16cc7a3a86d15151b558b83a479669831b3fec45
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wapiti-swagger/default.nix | 42 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/python-modules/wapiti-swagger/default.nix

diff --git a/pkgs/development/python-modules/wapiti-swagger/default.nix b/pkgs/development/python-modules/wapiti-swagger/default.nix
new file mode 100644
index 000000000000..16e6668ebdc3
--- /dev/null
+++ b/pkgs/development/python-modules/wapiti-swagger/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pyyaml,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "wapiti-swagger";
+  version = "0.1.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "wapiti-scanner";
+    repo = "wapiti_swagger";
+    tag = version;
+    hash = "sha256-On4R5+9+6w8CdZYQ8oxAfuxWTQZotkxjrIf497lETfw=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pyyaml
+  ];
+
+  pythonImportsCheck = [ "wapiti_swagger" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Library for parsing and generating request bodies from Swagger/OpenAPI specifications";
+    homepage = "https://github.com/wapiti-scanner/wapiti_swagger";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00cf3394fdf2..abbdf0421c2f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18780,6 +18780,8 @@ self: super: with self; {
 
   wapiti-arsenic = callPackage ../development/python-modules/wapiti-arsenic { };
 
+  wapiti-swagger = callPackage ../development/python-modules/wapiti-swagger { };
+
   waqiasync = callPackage ../development/python-modules/waqiasync { };
 
   warble = callPackage ../development/python-modules/warble { };
