From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zabbix-cli: 2.3.2 -> 3.1.2
Date: Sat, 05 Oct 2024 20:13:18 +0000
Message-ID: <346725.patch.9209761f2cde@nixpkgs.nixlore.dev>
In-Reply-To: <346725@nixpkgs.nixlore.dev>
References: <346725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346725/commits/9209761f2cdeba2ec398d62d5a6ed09cb7ad8b18
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/unioslo/zabbix-cli/compare/2.3.2...3.1.2
---
 pkgs/by-name/za/zabbix-cli/package.nix | 62 ++++++++++++++++++++------
 1 file changed, 48 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index 8103e81c3fd8..6229187599a8 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -1,40 +1,74 @@
 {
   lib,
   fetchFromGitHub,
-  python3,
+  python3Packages,
+  testers,
+  zabbix-cli,
 }:
 
-python3.pkgs.buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "zabbix-cli";
-  version = "2.3.2";
-  format = "setuptools";
+  version = "3.1.2";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usit-gd";
     repo = "zabbix-cli";
     rev = "refs/tags/${version}";
-    sha256 = "sha256-B5t/vxCmPdRR9YKOc2htI57Kmk1ZrpwPUln4JoUrK6g=";
+    hash = "sha256-It0SVbGNIxf2i4gleqVRAZCIks/Tf/WYSAgipOC+HwE=";
   };
 
-  propagatedBuildInputs = with python3.pkgs; [
-    packaging
-    requests
+  pythonRelaxDeps = [ "click-repl" ];
+
+  build-system = with python3Packages; [
+    hatchling
   ];
 
-  nativeCheckInputs = with python3.pkgs; [
+  dependencies =
+    with python3Packages;
+    [
+      click-repl
+      httpx
+      httpx.optional-dependencies.socks
+      packaging
+      platformdirs
+      pydantic
+      requests
+      rich
+      strenum
+      tomli
+      tomli-w
+      typer
+      typing-extensions
+    ]
+    ++ lib.optionals (pythonOlder "3.10") [
+      importlib-metadata
+    ];
+
+  nativeCheckInputs = with python3Packages; [
+    freezegun
+    inline-snapshot
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # TypeError: option values must be strings
-    "test_descriptor_del"
-    "test_initialize"
-  ];
+  # Otherwise tests will fail to create directory
+  # Permission denied: '/homeless-shelter'
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "zabbix_cli" ];
+
+  passthru.tests.version = testers.testVersion {
+    package = zabbix-cli;
+    command = "HOME=$(mktemp -d) zabbix-cli --version";
+  };
 
   meta = with lib; {
     description = "Command-line interface for Zabbix";
     homepage = "https://github.com/unioslo/zabbix-cli";
     license = licenses.gpl3Plus;
+    mainProgram = "zabbix-cli";
     maintainers = [ ];
   };
 }
