From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zabbix-cli: 3.1.3 -> 3.5.2
Date: Wed, 30 Apr 2025 20:40:48 +0000
Message-ID: <403152.patch.fea653ff0585@nixpkgs.nixlore.dev>
In-Reply-To: <403152@nixpkgs.nixlore.dev>
References: <403152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403152/commits/fea653ff05851e3d74fcf4705d87be7303c411cf
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/unioslo/zabbix-cli/releases/tag/3.5.2
https://github.com/unioslo/zabbix-cli/compare/3.1.3...3.5.2
---
 pkgs/by-name/za/zabbix-cli/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/za/zabbix-cli/package.nix b/pkgs/by-name/za/zabbix-cli/package.nix
index 50935d6caa40..a5faee7d7820 100644
--- a/pkgs/by-name/za/zabbix-cli/package.nix
+++ b/pkgs/by-name/za/zabbix-cli/package.nix
@@ -8,18 +8,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "zabbix-cli";
-  version = "3.1.3";
+  version = "3.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "usit-gd";
+    owner = "unioslo";
     repo = "zabbix-cli";
     tag = version;
-    hash = "sha256-hvLtc6owEOD29Y1oC7EmOOFp9P8hWOuj9N7qhtqkpks=";
+    hash = "sha256-Sgt3kVbyzNJCSVUYErHNOrgc7Jd3tIwYhwOESRPeAyw=";
   };
 
-  pythonRelaxDeps = [ "click-repl" ];
-
   build-system = with python3Packages; [
     hatchling
   ];
@@ -27,11 +25,11 @@ python3Packages.buildPythonApplication rec {
   dependencies =
     with python3Packages;
     [
-      click-repl
       httpx
       httpx.optional-dependencies.socks
       packaging
       platformdirs
+      prompt-toolkit
       pydantic
       requests
       rich
@@ -49,6 +47,7 @@ python3Packages.buildPythonApplication rec {
     freezegun
     inline-snapshot
     pytestCheckHook
+    pytest-httpserver
   ];
 
   # Otherwise tests will fail to create directory
@@ -64,11 +63,11 @@ python3Packages.buildPythonApplication rec {
     command = "HOME=$(mktemp -d) zabbix-cli --version";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Command-line interface for Zabbix";
     homepage = "https://github.com/unioslo/zabbix-cli";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     mainProgram = "zabbix-cli";
-    maintainers = [ maintainers.anthonyroussel ];
+    maintainers = [ lib.maintainers.anthonyroussel ];
   };
 }
