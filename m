From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpython: 0.24 -> 0.25
Date: Tue, 21 Jan 2025 13:12:43 +0000
Message-ID: <375530.patch.47bfbad3d4af@nixpkgs.nixlore.dev>
In-Reply-To: <375530@nixpkgs.nixlore.dev>
References: <375530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375530/commits/47bfbad3d4af4d8a30a1fde2e1292f66d7927c36
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bpython/default.nix        | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bpython/default.nix b/pkgs/development/python-modules/bpython/default.nix
index 15f562185e1b..d2f156fc3617 100644
--- a/pkgs/development/python-modules/bpython/default.nix
+++ b/pkgs/development/python-modules/bpython/default.nix
@@ -15,21 +15,26 @@
   typing-extensions,
   urwid,
   watchdog,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "bpython";
-  version = "0.24";
-  format = "setuptools";
+  version = "0.25";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-mHNv/XqMSP0r+1PYmKR19CQb3gtnISVwavBNnQj9Pb0=";
+    hash = "sha256-wkb8kJ723MJunYy0YVsOaxYT81Q9EiabGf/QeCFmxls=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     curtsies
     cwcwidth
     greenlet
@@ -57,11 +62,11 @@ buildPythonPackage rec {
     "test_syntaxerror"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Fancy curses interface to the Python interactive interpreter";
     homepage = "https://bpython-interpreter.org/";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       flokli
       dotlambda
     ];
