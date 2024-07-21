From: "Himadri Bhattacharjee" <107522312+lavafroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.deform: remove nose dependency
Date: Sun, 21 Jul 2024 13:55:25 +0000
Message-ID: <328917.patch.ca61124d6ac3@nixpkgs.nixlore.dev>
In-Reply-To: <328917@nixpkgs.nixlore.dev>
References: <328917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328917/commits/ca61124d6ac330d7fcb2d8d1dd4c0ca7cb11e214
X-GitHub-Login: lavafroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deform/default.nix          | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/deform/default.nix b/pkgs/development/python-modules/deform/default.nix
index c30add3f1edc..082c0a8ff447 100644
--- a/pkgs/development/python-modules/deform/default.nix
+++ b/pkgs/development/python-modules/deform/default.nix
@@ -8,7 +8,7 @@
   peppercorn,
   translationstring,
   zope-deprecation,
-  nose,
+  setuptools,
   coverage,
   beautifulsoup4,
   flaky,
@@ -19,14 +19,16 @@
 buildPythonPackage rec {
   pname = "deform";
   version = "2.0.15";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1e912937650c1dbb830079dd9c039950762a230223a567740fbf1b23f1090367";
+    hash = "sha256-HpEpN2UMHbuDAHndnAOZUHYqIwIjpWd0D78bI/EJA2c=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     chameleon
     colander
     iso8601
@@ -36,7 +38,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    nose
     coverage
     beautifulsoup4
     flaky
@@ -44,10 +45,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Form library with advanced features like nested forms";
     homepage = "https://docs.pylonsproject.org/projects/deform/en/latest/";
-    license = licenses.free; # http://www.repoze.org/LICENSE.txt
-    maintainers = with maintainers; [ domenkozar ];
+    # https://github.com/Pylons/deform/blob/fdc43d59de7d11b0e3ba1b92835b780cfe181719/LICENSE.txt
+    license = [ lib.licenses.bsd3 lib.licenses.cc-by-30 ];
+    maintainers = with lib.maintainers; [ domenkozar ];
   };
 }
