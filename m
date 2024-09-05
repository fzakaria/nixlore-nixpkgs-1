From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fdroidserver: 2.3a1 -> 2.3a2
Date: Thu, 05 Sep 2024 06:25:26 +0000
Message-ID: <339722.patch.9b2183cfde8f@nixpkgs.nixlore.dev>
In-Reply-To: <339722@nixpkgs.nixlore.dev>
References: <339722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339722/commits/9b2183cfde8f5bc97a0eae874530d75385beef6c
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fdroidserver/default.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index dd3f45769a50..9fce77574484 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -3,7 +3,6 @@
   fetchFromGitLab,
   fetchPypi,
   apksigner,
-  appdirs,
   buildPythonApplication,
   python3,
   installShellFiles,
@@ -17,8 +16,10 @@
   oscrypto,
   paramiko,
   pillow,
+  platformdirs,
   pyasn1,
   pyasn1-modules,
+  pycountry,
   python-vagrant,
   pyyaml,
   qrcode,
@@ -29,7 +30,7 @@
 }:
 
 let
-  version = "2.3a1";
+  version = "2.3a2";
 in
 buildPythonApplication {
   pname = "fdroidserver";
@@ -40,8 +41,8 @@ buildPythonApplication {
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
-    rev = "2.3a1";
-    hash = "sha256-K6P5yGx2ZXHJZ/VyHTbQAObsvcfnOatrpwiW+ixLTuA=";
+    rev = version;
+    hash = "sha256-nsAFBZqxo4XVWU6nBjo2T6VhU8U4I8h/FRXd1L240rk=";
   };
 
   pythonRelaxDeps = [
@@ -68,11 +69,11 @@ buildPythonApplication {
 
   nativeBuildInputs = [ installShellFiles ];
 
-  buildInputs = [ babel ];
+  build-system = [ babel ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     androguard
-    appdirs
+    platformdirs
     clint
     defusedxml
     gitpython
@@ -83,6 +84,7 @@ buildPythonApplication {
     pillow
     pyasn1
     pyasn1-modules
+    pycountry
     python-vagrant
     pyyaml
     qrcode
