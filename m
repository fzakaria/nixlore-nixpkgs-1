From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python312Packages.automx2: 2024.2 -> 2025.1.1
Date: Sat, 18 Jan 2025 19:17:11 +0000
Message-ID: <374868.patch.fe7df864177e@nixpkgs.nixlore.dev>
In-Reply-To: <374868@nixpkgs.nixlore.dev>
References: <374868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374868/commits/fe7df864177e53495e05362d66f64182c88ab6b7
X-GitHub-Login: jrhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/automx2/default.nix           | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix
index 8b3604c4e2c2..64c9427232ac 100644
--- a/pkgs/development/python-modules/automx2/default.nix
+++ b/pkgs/development/python-modules/automx2/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   flask,
   flask-migrate,
+  flask-sqlalchemy,
   ldap3,
   pytestCheckHook,
   pythonOlder,
@@ -12,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "automx2";
-  version = "2024.2";
+  version = "2025.1.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,14 +22,15 @@ buildPythonPackage rec {
     owner = "rseichter";
     repo = "automx2";
     tag = version;
-    hash = "sha256-7SbSKSjDHTppdqfPPKvuWbdoksHa6BMIOXOq0jDggTE=";
+    hash = "sha256-wsKE1lplFUOi6i12ZMV9Oidc58jyuYawbAxJ4qqcYmg=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     flask
     flask-migrate
+    flask-sqlalchemy
     ldap3
   ];
 
@@ -36,11 +38,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "automx2" ];
 
-  meta = with lib; {
+  meta = {
     description = "Email client configuration made easy";
     homepage = "https://rseichter.github.io/automx2/";
     changelog = "https://github.com/rseichter/automx2/blob/${version}/CHANGELOG";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ twey ];
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ twey ];
   };
 }
