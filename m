From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdkmanager: 0.6.8 -> 0.6.11
Date: Fri, 28 Feb 2025 02:04:45 +0000
Message-ID: <385699.patch.a253d33898ee@nixpkgs.nixlore.dev>
In-Reply-To: <385699@nixpkgs.nixlore.dev>
References: <385699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385699/commits/a253d33898eedfe6c9a6122eb10f87ec1411ce81
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sdkmanager/default.nix          | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/sdkmanager/default.nix b/pkgs/development/python-modules/sdkmanager/default.nix
index ebe1b685ff23..d8352bbe18db 100644
--- a/pkgs/development/python-modules/sdkmanager/default.nix
+++ b/pkgs/development/python-modules/sdkmanager/default.nix
@@ -13,16 +13,16 @@
 
 buildPythonPackage rec {
   pname = "sdkmanager";
-  version = "0.6.8";
+  version = "0.6.11";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
 
   src = fetchFromGitLab {
     owner = "fdroid";
-    repo = pname;
-    rev = version;
-    hash = "sha256-Ev90WS/T+Rb8h/21XHQdy/GePhGiYWwyfP88OUyBojQ=";
+    repo = "sdkmanager";
+    tag = version;
+    hash = "sha256-UBBko5copc5y9kdUr8jqJgijxRLfpRuJmT1QSow/eVg=";
   };
 
   pythonRelaxDeps = [ "urllib3" ];
@@ -47,11 +47,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "sdkmanager" ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://gitlab.com/fdroid/sdkmanager";
     description = "Drop-in replacement for sdkmanager from the Android SDK written in Python";
     mainProgram = "sdkmanager";
-    license = licenses.agpl3Plus;
-    maintainers = with maintainers; [ linsui ];
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ linsui ];
   };
 }
