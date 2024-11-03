From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _64gram: nixfmt
Date: Sun, 03 Nov 2024 12:51:44 +0000
Message-ID: <353359.patch.38df7459b30a@nixpkgs.nixlore.dev>
In-Reply-To: <353359@nixpkgs.nixlore.dev>
References: <353359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353359/commits/38df7459b30a4240af2b152f1952190f877518a1
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_6/_64gram/package.nix | 28 ++++++++++++++--------------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/_6/_64gram/package.nix b/pkgs/by-name/_6/_64gram/package.nix
index b921efbf2dbc..8daafe47605f 100644
--- a/pkgs/by-name/_6/_64gram/package.nix
+++ b/pkgs/by-name/_6/_64gram/package.nix
@@ -1,9 +1,10 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchpatch
-, telegram-desktop
-, nix-update-script
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  telegram-desktop,
+  nix-update-script,
 }:
 
 telegram-desktop.overrideAttrs (old: rec {
@@ -14,12 +15,11 @@ telegram-desktop.overrideAttrs (old: rec {
     owner = "TDesktop-x64";
     repo = "tdesktop";
     rev = "v${version}";
-
     fetchSubmodules = true;
     hash = "sha256-vRiAIGY3CU5+hsdn8xiNbgvSM3eGRVwnvsSmSoaDN/k=";
   };
 
-  patches = (old.patches or []) ++ [
+  patches = (old.patches or [ ]) ++ [
     (fetchpatch {
       url = "https://github.com/TDesktop-x64/tdesktop/commit/c996ccc1561aed089c8b596f6ab3844335bbf1df.patch";
       revert = true;
@@ -27,20 +27,20 @@ telegram-desktop.overrideAttrs (old: rec {
     })
   ];
 
-  cmakeFlags = (old.cmakeFlags or []) ++ [
+  cmakeFlags = (old.cmakeFlags or [ ]) ++ [
     (lib.cmakeBool "DESKTOP_APP_DISABLE_AUTOUPDATE" true)
     (lib.cmakeBool "disable_autoupdate" true)
   ];
 
-  passthru.updateScript = nix-update-script {};
+  passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     description = "Unofficial Telegram Desktop providing Windows 64bit build and extra features";
-    license = licenses.gpl3Only;
-    platforms = platforms.all;
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
     homepage = "https://github.com/TDesktop-x64/tdesktop";
     changelog = "https://github.com/TDesktop-x64/tdesktop/releases/tag/v${version}";
-    maintainers = with maintainers; [ clot27 ];
+    maintainers = with lib.maintainers; [ clot27 ];
     mainProgram = "telegram-desktop";
     broken = stdenv.hostPlatform.isDarwin;
   };
