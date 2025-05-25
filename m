From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] mcpo: 0.0.17 -> 0.0.18
Date: Sun, 25 May 2025 16:13:12 +0000
Message-ID: <410836.patch.967d41114955@nixpkgs.nixlore.dev>
In-Reply-To: <410836@nixpkgs.nixlore.dev>
References: <410836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410836/commits/967d41114955ff0658eaa7681e1437564a3137f1
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mcpo/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mcpo/default.nix b/pkgs/development/python-modules/mcpo/default.nix
index db7d6fbec6a3..37c312d805ce 100644
--- a/pkgs/development/python-modules/mcpo/default.nix
+++ b/pkgs/development/python-modules/mcpo/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage rec {
   pname = "mcpo";
-  version = "0.0.17";
+  version = "0.0.18";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -35,7 +35,7 @@ buildPythonPackage rec {
     owner = "open-webui";
     repo = "mcpo";
     tag = "v${version}";
-    hash = "sha256-oubMRHiG6JbfMI5MYmRt4yNDI8Moi4h7iBZPgkdPGd4=";
+    hash = "sha256-wTLQx6ws2inpmV+o7uFmjLzRKaipM6DZy+QxumzvSkw=";
   };
 
   build-system = [
@@ -62,6 +62,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = [
+    # Tests failing in sandbox
+    "test_reload_config_handler"
+    "test_validate_server_config_disabled_tools_invalid"
+  ];
+
   pythonImportsCheck = [ "mcpo" ];
 
   meta = {
