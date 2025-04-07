From: "gautaz" <11046232+gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yewtube: override httpx dependency to 0.27.2
Date: Mon, 07 Apr 2025 11:54:03 +0000
Message-ID: <396811.patch.6a43d37cc479@nixpkgs.nixlore.dev>
In-Reply-To: <396811@nixpkgs.nixlore.dev>
References: <396811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396811/commits/6a43d37cc4790c79a8a045c3286203dcc5e1659e
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is currently necessary to work around the following yewtube issue:
https://github.com/mps-youtube/yewtube/issues/1303
---
 pkgs/by-name/ye/yewtube/package.nix | 25 +++++++++++++++++++++----
 1 file changed, 21 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ye/yewtube/package.nix b/pkgs/by-name/ye/yewtube/package.nix
index 18b3746925ce..2660d678abdb 100644
--- a/pkgs/by-name/ye/yewtube/package.nix
+++ b/pkgs/by-name/ye/yewtube/package.nix
@@ -1,10 +1,27 @@
 {
   lib,
-  python3Packages,
+  python3,
   fetchFromGitHub,
+  fetchPypi,
 }:
 
-python3Packages.buildPythonApplication rec {
+let
+  python = python3.override {
+    packageOverrides = self: super: {
+      # yewtube currently does not support httpx>=0.28.0, see:
+      # https://github.com/mps-youtube/yewtube/issues/1303
+      httpx = super.httpx.overridePythonAttrs rec {
+        version = "0.27.2";
+        src = fetchPypi {
+          pname = "httpx";
+          inherit version;
+          hash = "sha256-98K+HS88PDFg1EGAJAayBsK3b1lHsREV5t8QxsZeZsI=";
+        };
+      };
+    };
+  };
+in
+python.pkgs.buildPythonApplication rec {
   pname = "yewtube";
   version = "2.12.1";
 
@@ -22,7 +39,7 @@ python3Packages.buildPythonApplication rec {
       --replace "__version__ =" "__version__ = '${version}' #"
   '';
 
-  propagatedBuildInputs = with python3Packages; [
+  propagatedBuildInputs = with python.pkgs; [
     pyperclip
     requests
     youtube-search-python
@@ -30,7 +47,7 @@ python3Packages.buildPythonApplication rec {
     pylast
   ];
 
-  checkInputs = with python3Packages; [
+  checkInputs = with python.pkgs; [
     pytestCheckHook
     dbus-python
     pygobject3
