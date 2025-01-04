From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] Revert "treewide: format all inactive Nix files" for iterm2 Commit d9d87c51960050e89c79e4025082ed965e770d68
Date: Sat, 04 Jan 2025 11:55:56 +0000
Message-ID: <370837.patch.3cefd48d6256@nixpkgs.nixlore.dev>
In-Reply-To: <370837@nixpkgs.nixlore.dev>
References: <370837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370837/commits/3cefd48d62563859a36eedccf529a161bc6b1c98
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/package.nix | 38 ++++++++++--------------------
 1 file changed, 13 insertions(+), 25 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index a01e20c3717d..dc9542be003d 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -1,26 +1,20 @@
-{
-  fetchzip,
-  lib,
-  stdenvNoCC,
-}:
+{ fetchzip, lib, stdenvNoCC }:
 
-/*
-  This cannot be built from source as it requires entitlements and
-  for that it needs to be code signed. Automatic updates will have
-  to be disabled via preferences instead of at build time. To do
-  that edit $HOME/Library/Preferences/com.googlecode.iterm2.plist
-  and add:
-  SUEnableAutomaticChecks = 0;
-*/
+ /*
+ This cannot be built from source as it requires entitlements and
+ for that it needs to be code signed. Automatic updates will have
+ to be disabled via preferences instead of at build time. To do
+ that edit $HOME/Library/Preferences/com.googlecode.iterm2.plist
+ and add:
+ SUEnableAutomaticChecks = 0;
+ */
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
   version = "3.5.4";
 
   src = fetchzip {
-    url = "https://iterm2.com/downloads/stable/iTerm2-${
-      lib.replaceStrings [ "." ] [ "_" ] version
-    }.zip";
+    url = "https://iterm2.com/downloads/stable/iTerm2-${lib.replaceStrings ["."] ["_"] version}.zip";
     hash = "sha256-Sxj8OnaXh+UdAAf2hoHBQ8TuczYykhV37XvalNpwq7U=";
   };
 
@@ -43,16 +37,10 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "Replacement for Terminal and the successor to iTerm";
     homepage = "https://www.iterm2.com/";
-    hydraPlatforms = [ ]; # The build is little more than copying the binary
+    hydraPlatforms = []; # The build is little more than copying the binary
     license = licenses.gpl2;
-    maintainers = with maintainers; [
-      steinybot
-      tricktron
-    ];
-    platforms = [
-      "x86_64-darwin"
-      "aarch64-darwin"
-    ];
+    maintainers = with maintainers; [ steinybot tricktron ];
+    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
   };
 }
