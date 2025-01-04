From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] iterm2: format
Date: Sat, 04 Jan 2025 11:55:58 +0000
Message-ID: <370837.patch.b567e666d276@nixpkgs.nixlore.dev>
In-Reply-To: <370837@nixpkgs.nixlore.dev>
References: <370837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370837/commits/b567e666d2761dcec0426cd412bc33dad8b9d92e
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/iterm2/package.nix | 38 ++++++++++++++++++++----------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/it/iterm2/package.nix b/pkgs/by-name/it/iterm2/package.nix
index 5c90f55b4625..fefa6abd446a 100644
--- a/pkgs/by-name/it/iterm2/package.nix
+++ b/pkgs/by-name/it/iterm2/package.nix
@@ -1,20 +1,26 @@
-{ fetchzip, lib, stdenvNoCC }:
+{
+  fetchzip,
+  lib,
+  stdenvNoCC,
+}:
 
- /*
- This cannot be built from source as it requires entitlements and
- for that it needs to be code signed. Automatic updates will have
- to be disabled via preferences instead of at build time. To do
- that edit $HOME/Library/Preferences/com.googlecode.iterm2.plist
- and add:
- SUEnableAutomaticChecks = 0;
- */
+/*
+  This cannot be built from source as it requires entitlements and
+  for that it needs to be code signed. Automatic updates will have
+  to be disabled via preferences instead of at build time. To do
+  that edit $HOME/Library/Preferences/com.googlecode.iterm2.plist
+  and add:
+  SUEnableAutomaticChecks = 0;
+*/
 
 stdenvNoCC.mkDerivation rec {
   pname = "iterm2";
   version = "3.5.10";
 
   src = fetchzip {
-    url = "https://iterm2.com/downloads/stable/iTerm2-${lib.replaceStrings ["."] ["_"] version}.zip";
+    url = "https://iterm2.com/downloads/stable/iTerm2-${
+      lib.replaceStrings [ "." ] [ "_" ] version
+    }.zip";
     hash = "sha256-tvHAuHitB5Du8hqaBXmWzplrmaLF6QxV8SNsRyfCUfM=";
   };
 
@@ -37,10 +43,16 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     description = "Replacement for Terminal and the successor to iTerm";
     homepage = "https://www.iterm2.com/";
-    hydraPlatforms = []; # The build is little more than copying the binary
+    hydraPlatforms = [ ]; # The build is little more than copying the binary
     license = licenses.gpl2;
-    maintainers = with maintainers; [ steinybot tricktron ];
-    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
+    maintainers = with maintainers; [
+      steinybot
+      tricktron
+    ];
+    platforms = [
+      "x86_64-darwin"
+      "aarch64-darwin"
+    ];
     sourceProvenance = [ sourceTypes.binaryNativeCode ];
   };
 }
