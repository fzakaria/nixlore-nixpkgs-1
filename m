From: "Adam Dinwoodie" <adam@dinwoodie.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azuredatastudio: fix file dialogs
Date: Sun, 16 Feb 2025 23:02:46 +0000
Message-ID: <382684.patch.ea9df35f4cdc@nixpkgs.nixlore.dev>
In-Reply-To: <382684@nixpkgs.nixlore.dev>
References: <382684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382684/commits/ea9df35f4cdc5578d7b8d33b8bd665605f9a98e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

File open dialogs in Azure Data Studio cause the application to crash.
As documented in #225989, this can be worked around by setting
XDG_DATA_DIRS, but the correct fix is to use GApps hooks.  Add those to
the program packaging, and move the custom fixup phase to a pre-fixup
hook, so the main hooks also get run.

Fixes #225989

(cherry picked from commit 8e85f23d0e4dc4700319dac3c5a67ae48b2d2b64)
---
 pkgs/by-name/az/azuredatastudio/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index 3c3583e7ad4e..8d73c999f616 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -28,6 +28,7 @@
   openssl,
   pango,
   systemd,
+  wrapGAppsHook3,
   xorg,
   zlib,
 }:
@@ -108,6 +109,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
     copyDesktopItems
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -180,7 +182,7 @@ stdenv.mkDerivation rec {
     sqltoolsserviceRpath
   ];
 
-  fixupPhase = ''
+  preFixup = ''
     fix_sqltoolsservice()
     {
       mv ${sqltoolsservicePath}/$1 ${sqltoolsservicePath}/$1_old
