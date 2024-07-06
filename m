From: "John Chadwick" <john@jchw.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fdroidserver: unstable-2023-10-23 -> 2.3a1
Date: Sat, 06 Jul 2024 18:29:04 +0000
Message-ID: <325093.patch.d1b3b72e843e@nixpkgs.nixlore.dev>
In-Reply-To: <325093@nixpkgs.nixlore.dev>
References: <325093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325093/commits/d1b3b72e843e15a60e688700cec4e038cadfe7c7
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/fdroidserver/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index 00bf04a08df6..dd3f45769a50 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -3,6 +3,7 @@
   fetchFromGitLab,
   fetchPypi,
   apksigner,
+  appdirs,
   buildPythonApplication,
   python3,
   installShellFiles,
@@ -13,6 +14,7 @@
   gitpython,
   libcloud,
   mwclient,
+  oscrypto,
   paramiko,
   pillow,
   pyasn1,
@@ -22,26 +24,28 @@
   qrcode,
   requests,
   ruamel-yaml,
+  sdkmanager,
   yamllint,
 }:
 
 let
-  version = "unstable-2023-10-23";
+  version = "2.3a1";
 in
 buildPythonApplication {
   pname = "fdroidserver";
   inherit version;
 
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
-    rev = "f4b10cf83935432d19948dac669964384bef0728";
-    hash = "sha256-GmR6Td5pScwEKK9W6m26xQV4XxBdZ7frN2UvwUGY4Dw=";
+    rev = "2.3a1";
+    hash = "sha256-K6P5yGx2ZXHJZ/VyHTbQAObsvcfnOatrpwiW+ixLTuA=";
   };
 
   pythonRelaxDeps = [
+    "androguard"
     "pyasn1"
     "pyasn1-modules"
   ];
@@ -68,11 +72,13 @@ buildPythonApplication {
 
   propagatedBuildInputs = [
     androguard
+    appdirs
     clint
     defusedxml
     gitpython
     libcloud
     mwclient
+    oscrypto
     paramiko
     pillow
     pyasn1
@@ -88,6 +94,7 @@ buildPythonApplication {
         hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
       };
     }))
+    sdkmanager
     yamllint
   ];
 
