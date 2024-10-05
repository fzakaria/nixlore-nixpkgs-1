From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zabbix-cli: migrate to pkgs/by-name, reformat with nixfmt-rfc-style
Date: Sat, 05 Oct 2024 20:13:17 +0000
Message-ID: <346725.patch.878f43f915eb@nixpkgs.nixlore.dev>
In-Reply-To: <346725@nixpkgs.nixlore.dev>
References: <346725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346725/commits/878f43f915ebbbc81c88f9362b58bd4c33a4de90
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/za/zabbix-cli/package.nix | 40 ++++++++++++++++++++++++++
 pkgs/tools/misc/zabbix-cli/default.nix | 39 -------------------------
 pkgs/top-level/all-packages.nix        |  2 --
 3 files changed, 40 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/za/zabbix-cli/package.nix
 delete mode 100644 pkgs/tools/misc/zabbix-cli/default.nix

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
new file mode 100644
index 000000000000..8103e81c3fd8
--- /dev/null
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+}:
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "zabbix-cli";
+  version = "2.3.2";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "usit-gd";
+    repo = "zabbix-cli";
+    rev = "refs/tags/${version}";
+    sha256 = "sha256-B5t/vxCmPdRR9YKOc2htI57Kmk1ZrpwPUln4JoUrK6g=";
+  };
+
+  propagatedBuildInputs = with python3.pkgs; [
+    packaging
+    requests
+  ];
+
+  nativeCheckInputs = with python3.pkgs; [
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # TypeError: option values must be strings
+    "test_descriptor_del"
+    "test_initialize"
+  ];
+
+  meta = with lib; {
+    description = "Command-line interface for Zabbix";
+    homepage = "https://github.com/unioslo/zabbix-cli";
+    license = licenses.gpl3Plus;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/tools/misc/zabbix-cli/default.nix b/pkgs/tools/misc/zabbix-cli/default.nix
deleted file mode 100644
index 49f8d504d701..000000000000
--- a/pkgs/tools/misc/zabbix-cli/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib
-, fetchFromGitHub
-, python3
-}:
-
-python3.pkgs.buildPythonApplication rec {
-  pname = "zabbix-cli";
-  version = "2.3.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "usit-gd";
-    repo = "zabbix-cli";
-    rev = "refs/tags/${version}";
-    sha256 = "sha256-B5t/vxCmPdRR9YKOc2htI57Kmk1ZrpwPUln4JoUrK6g=";
-  };
-
-  propagatedBuildInputs = with python3.pkgs; [
-    packaging
-    requests
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    pytestCheckHook
-  ];
-
-  disabledTests = [
-    # TypeError: option values must be strings
-    "test_descriptor_del"
-    "test_initialize"
-  ];
-
-  meta = with lib; {
-    description = "Command-line interface for Zabbix";
-    homepage = "https://github.com/unioslo/zabbix-cli";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8630eb31bed5..de6e0d626bcd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7285,8 +7285,6 @@ with pkgs;
 
   z-lua = callPackage ../tools/misc/z-lua { };
 
-  zabbix-cli = callPackage ../tools/misc/zabbix-cli { };
-
   zabbixctl = callPackage ../tools/misc/zabbixctl { };
 
   zee = callPackage ../applications/editors/zee {
