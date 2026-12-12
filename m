From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] paperless-ngx: 3.5.1 -> 3.6.0
Date: Sat, 12 Dec 2026 17:54:18 +0000
Message-ID: <601443.patch.925970ccae0b@nixpkgs.nixlore.dev>
In-Reply-To: <601443@nixpkgs.nixlore.dev>
References: <601443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601443/commits/925970ccae0b8d8a9a8ad8182fb5b837cdf64de8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212175418.RoDX1VHHmnwrVIv401U2Gx3hc-NVMV-rVeCo3tj5wwA@z>

Diff: https://github.com/paperless-ngx/paperless-ngx/compare/v3.5.1...v3.6.0

Changelog: https://github.com/paperless-ngx/paperless-ngx/releases/tag/v3.6.0
---
 pkgs/by-name/pa/paperless-ngx/frontend.nix |  8 ++++----
 pkgs/by-name/pa/paperless-ngx/package.nix  | 12 +++++-------
 2 files changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/pa/paperless-ngx/frontend.nix b/pkgs/by-name/pa/paperless-ngx/frontend.nix
index bff9bcf6c89c..16bfb379713b 100644
--- a/pkgs/by-name/pa/paperless-ngx/frontend.nix
+++ b/pkgs/by-name/pa/paperless-ngx/frontend.nix
@@ -3,7 +3,7 @@
   lib,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_10,
+  pnpm_11,
   nodejs,
   node-gyp,
   pkg-config,
@@ -16,7 +16,7 @@
   buildPackages,
 }:
 let
-  pnpm = pnpm_10;
+  pnpm = pnpm_11;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "paperless-ngx-frontend";
@@ -27,8 +27,8 @@ stdenv.mkDerivation (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit pnpm;
     inherit (finalAttrs) pname version src;
-    fetcherVersion = 4;
-    hash = "sha256-E+LGBtLTJ8LllIalNtZta7dSWhqBTIU1Pm/jLQpfSJw=";
+    fetcherVersion = 5;
+    hash = "sha256-3+vSotft2SK8TMl9WplakSQOljj1pAoJjNW9fM6h01w=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index cd6c78b996ed..dd6910f4fcc7 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -59,14 +59,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "paperless-ngx";
-  version = "3.5.1";
+  version = "3.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "paperless-ngx";
     repo = "paperless-ngx";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sb3gg7Jla5OErT5iz6DP45IqfithmRMPTjqTiMwvHYw=";
+    hash = "sha256-ik7ZOmIJqUtYzCqt6P6IlkGeeRZFXUm/Lirsf7whXYI=";
   };
 
   postPatch = ''
@@ -83,16 +83,14 @@ pythonPackages.buildPythonApplication (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
-    "django-allauth"
+    "celery"
     "python-ipware"
     "redis"
-    "regex"
-    "torch"
-    "turbohtml"
+    "sqlite-vec"
     # requested by maintainer
+    "filelock"
     "imap-tools"
     "ocrmypdf"
-    "filelock"
   ];
 
   dependencies =
