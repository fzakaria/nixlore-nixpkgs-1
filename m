From: "zi3m5f" <113244000+zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] labwc: 0.8.0 -> 0.8.1
Date: Mon, 28 Oct 2024 22:40:05 +0000
Message-ID: <351990.patch.96d23f8b5621@nixpkgs.nixlore.dev>
In-Reply-To: <351990@nixpkgs.nixlore.dev>
References: <351990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351990/commits/96d23f8b562125e697d7e62ac8c53a7497efc294
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add libsfdo (https://github.com/labwc/labwc/blob/master/NEWS.md#081)
and versionCheckHook
---
 pkgs/by-name/la/labwc/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
index 594a255bb989..2e610c83647a 100644
--- a/pkgs/by-name/la/labwc/package.nix
+++ b/pkgs/by-name/la/labwc/package.nix
@@ -8,6 +8,7 @@
   libinput,
   libpng,
   librsvg,
+  libsfdo,
   libxcb,
   libxkbcommon,
   libxml2,
@@ -17,6 +18,7 @@
   pkg-config,
   scdoc,
   stdenv,
+  versionCheckHook,
   wayland,
   wayland-protocols,
   wayland-scanner,
@@ -27,13 +29,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "labwc";
-  version = "0.8.0";
+  version = "0.8.1";
 
   src = fetchFromGitHub {
     owner = "labwc";
     repo = "labwc";
     rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-1PyPk6r/hXkC0EfOIeDqNGrrpvo616derD9u7i3XjkA=";
+    hash = "sha256-TXxdjMkzZQoCqkZBqus5eCBEhA/nvxNNXaNHUTGFQDQ=";
   };
 
   outputs = [
@@ -58,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libinput
     libpng
     librsvg
+    libsfdo
     libxcb
     libxkbcommon
     libxml2
@@ -69,10 +72,15 @@ stdenv.mkDerivation (finalAttrs: {
     xwayland
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   mesonFlags = [ (lib.mesonEnable "xwayland" true) ];
 
   strictDeps = true;
 
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
   passthru = {
     providedSessions = [ "labwc" ];
   };
@@ -80,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/labwc/labwc";
     description = "Wayland stacking compositor, inspired by Openbox";
+    changelog = "https://github.com/labwc/labwc/blob/master/NEWS.md";
     license = with lib.licenses; [ gpl2Plus ];
     mainProgram = "labwc";
     maintainers = with lib.maintainers; [ AndersonTorres ];
