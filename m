From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ssh-mitm: 4.1.1 -> 5.0.0
Date: Mon, 04 Nov 2024 20:21:08 +0000
Message-ID: <353704.patch.a19f263bccb9@nixpkgs.nixlore.dev>
In-Reply-To: <353704@nixpkgs.nixlore.dev>
References: <353704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353704/commits/a19f263bccb947c5bcd1f77902424ab9cb43202e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ssh-mitm/ssh-mitm/compare/refs/tags/4.1.1...5.0.0

Changelog: https://github.com/ssh-mitm/ssh-mitm/blob/5.0.0/CHANGELOG.md
---
 pkgs/tools/security/ssh-mitm/default.nix | 19 ++++++-------------
 1 file changed, 6 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/security/ssh-mitm/default.nix b/pkgs/tools/security/ssh-mitm/default.nix
index 7020bcf32d9a..e17925444dea 100644
--- a/pkgs/tools/security/ssh-mitm/default.nix
+++ b/pkgs/tools/security/ssh-mitm/default.nix
@@ -12,19 +12,11 @@ let
     self = py;
     packageOverrides = self: super: {
       paramiko = super.paramiko.overridePythonAttrs (oldAttrs: rec {
-        version = "3.3.1";
+        version = "3.4.1";
         src = oldAttrs.src.override {
           inherit version;
-          hash = "sha256-ajd3qWGshtvvN1xfW41QAUoaltD9fwVKQ7yIATSw/3c=";
+          hash = "sha256-ixUwKHCvf2ZS8uA4l1wdKXPwYEbLXX1lNVZos+y+zgw=";
         };
-        patches = [
-          (fetchpatch {
-            name = "Use-pytest-s-setup_method-in-pytest-8-the-nose-method-setup-is-deprecated.patch";
-            url = "https://github.com/paramiko/paramiko/pull/2349.diff";
-            hash = "sha256-4CTIZ9BmzRdh+HOwxSzfM9wkUGJOnndctK5swqqsIvU=";
-          })
-
-        ];
         dependencies = oldAttrs.dependencies ++ [ python3.pkgs.icecream ];
       });
     };
@@ -35,14 +27,14 @@ with py.pkgs;
 
 buildPythonApplication rec {
   pname = "ssh-mitm";
-  version = "4.1.1";
+  version = "5.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ssh-mitm";
     repo = "ssh-mitm";
     rev = "refs/tags/${version}";
-    hash = "sha256-Uf1B7oEZyNWj4TjrLvEfFdxsvsGeMLXFsSdxGLUV4ZU=";
+    hash = "sha256-jRheKLAXbbMyxdtDSJ4QSN4PoUM2YoK7nmU5xqPq7DY=";
   };
 
   build-system = [
@@ -50,7 +42,8 @@ buildPythonApplication rec {
     hatch-requirements-txt
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
+    appimage
     argcomplete
     colored
     packaging
