From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: 2026.11.0 -> 2026.11.1
Date: Fri, 11 Dec 2026 18:26:22 +0000
Message-ID: <600948.patch.da62c4f682e0@nixpkgs.nixlore.dev>
In-Reply-To: <600948@nixpkgs.nixlore.dev>
References: <600948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600948/commits/da62c4f682e09e9df6ece7dfad3b6b0bd0c5838d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitwarden/clients/compare/desktop-v2026.11.0...desktop-v2026.11.1

Changelog: https://github.com/bitwarden/clients/releases/tag/desktop-v2026.11.1
---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index e054208f1b99..8a2ab190f73b 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -5,7 +5,7 @@
   copyDesktopItems,
   dart-sass,
   darwin,
-  electron_43,
+  electron_45,
   fetchFromGitHub,
   gnome-keyring,
   jq,
@@ -23,17 +23,17 @@
 
 let
   icon = "bitwarden";
-  electron = electron_43;
+  electron = electron_45;
 in
 buildNpmPackage (finalAttrs: {
   pname = "bitwarden-desktop";
-  version = "2026.11.0";
+  version = "2026.11.1";
 
   src = fetchFromGitHub {
     owner = "bitwarden";
     repo = "clients";
     tag = "desktop-v${finalAttrs.version}";
-    hash = "sha256-l/YdVJveeQC0dNCCzeM5ns19QKyOcSohUgA2RNP/VMU=";
+    hash = "sha256-V3CtHi1wBHl8fpe4rgfDRT+6zFBYWn8JdWni981a4oM=";
   };
 
   patches = [
@@ -74,7 +74,7 @@ buildNpmPackage (finalAttrs: {
 
   npmWorkspace = "apps/desktop";
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-I+8QA5r2cDhmGg8YxNmVurhyVU8vCwU4qXTDg4VelRQ=";
+  npmDepsHash = "sha256-qvSiUTn+EJPmRB7ljT6NmGGzYvpbpiaufRHWUUpddOc=";
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs)
@@ -84,7 +84,7 @@ buildNpmPackage (finalAttrs: {
       cargoRoot
       patches
       ;
-    hash = "sha256-fUMCzkAUCiCdH0FdiyEQZIvcHJUGPv1YASwLOHEwN4E=";
+    hash = "sha256-tTURS+Aol7+oCOy1KlhodjvDeKUjgl55Ju7E+XJsioE=";
   };
   cargoRoot = "apps/desktop/desktop_native";
 
