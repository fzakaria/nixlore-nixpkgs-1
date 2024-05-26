From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fdroidserver: unstable-2023-10-23 -> 2.2.2
Date: Sun, 26 May 2024 06:40:09 +0000
Message-ID: <314774.patch.d9859c08d9ed@nixpkgs.nixlore.dev>
In-Reply-To: <314774@nixpkgs.nixlore.dev>
References: <314774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314774/commits/d9859c08d9eda53dc97606cb9bebc102df115142
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://gitlab.com/fdroid/fdroidserver/-/blob/2.2.2/CHANGELOG.md
---
 .../tools/fdroidserver/default.nix            | 26 ++++++++-----------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/fdroidserver/default.nix b/pkgs/development/tools/fdroidserver/default.nix
index 4bf70a004d3e..ba964a1c1948 100644
--- a/pkgs/development/tools/fdroidserver/default.nix
+++ b/pkgs/development/tools/fdroidserver/default.nix
@@ -1,6 +1,5 @@
 { lib
 , fetchFromGitLab
-, fetchPypi
 , apksigner
 , buildPythonApplication
 , python3
@@ -12,7 +11,6 @@
 , defusedxml
 , gitpython
 , libcloud
-, mwclient
 , paramiko
 , pillow
 , pyasn1
@@ -22,21 +20,25 @@
 , qrcode
 , requests
 , ruamel-yaml
+, sdkmanager
+, setuptools
 , yamllint
 }:
 
 buildPythonApplication rec {
   pname = "fdroidserver";
-  version = "unstable-2023-10-23";
-  format = "setuptools";
+  version = "2.2.2";
+  pyproject = true;
 
   src = fetchFromGitLab {
     owner = "fdroid";
     repo = "fdroidserver";
-    rev = "f4b10cf83935432d19948dac669964384bef0728";
-    hash = "sha256-GmR6Td5pScwEKK9W6m26xQV4XxBdZ7frN2UvwUGY4Dw=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-fNgm0iw9TbcEISWu33tSi9THOr51qCbKNxoWeJlAex0=";
   };
 
+  build-system = [ setuptools ];
+
   pythonRelaxDeps = [
     "pyasn1"
     "pyasn1-modules"
@@ -67,13 +69,12 @@ buildPythonApplication rec {
     babel
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     androguard
     clint
     defusedxml
     gitpython
     libcloud
-    mwclient
     paramiko
     pillow
     pyasn1
@@ -82,13 +83,8 @@ buildPythonApplication rec {
     pyyaml
     qrcode
     requests
-    (ruamel-yaml.overrideAttrs (old: {
-      src = fetchPypi {
-        pname = "ruamel.yaml";
-        version = "0.17.21";
-        hash = "sha256-i3zml6LyEnUqNcGsQURx3BbEJMlXO+SSa1b/P10jt68=";
-      };
-    }))
+    ruamel-yaml
+    sdkmanager
     yamllint
   ];
 
