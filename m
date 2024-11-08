From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lapce: unbreak x86_64-darwin
Date: Fri, 08 Nov 2024 19:17:18 +0000
Message-ID: <354566.patch.896db32853f5@nixpkgs.nixlore.dev>
In-Reply-To: <354566@nixpkgs.nixlore.dev>
References: <354566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354566/commits/896db32853f5383d687fb8d78cffb1c99c068fce
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/lapce/default.nix | 14 ++------------
 pkgs/top-level/all-packages.nix             |  1 -
 2 files changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/lapce/default.nix b/pkgs/applications/editors/lapce/default.nix
index 68ff13a0212a..8ebeaecc0481 100644
--- a/pkgs/applications/editors/lapce/default.nix
+++ b/pkgs/applications/editors/lapce/default.nix
@@ -14,15 +14,11 @@
 , libGL
 , libobjc
 , libxkbcommon
-, Security
-, CoreServices
-, ApplicationServices
-, Carbon
-, AppKit
 , wrapGAppsHook3
 , wayland
 , gobject-introspection
 , xorg
+, apple-sdk_11
 }:
 let
   rpathLibs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -93,11 +89,7 @@ rustPlatform.buildRustPackage rec {
     fontconfig
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     libobjc
-    Security
-    CoreServices
-    ApplicationServices
-    Carbon
-    AppKit
+    apple-sdk_11
   ];
 
   postInstall = if stdenv.hostPlatform.isLinux then ''
@@ -124,7 +116,5 @@ rustPlatform.buildRustPackage rec {
     license = with licenses; [ asl20 ];
     maintainers = with maintainers; [ elliot ];
     mainProgram = "lapce";
-    # Undefined symbols for architecture x86_64: "_NSPasteboardTypeFileURL"
-    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c36270c67f3d..ed542eeaa401 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5293,7 +5293,6 @@ with pkgs;
 
   lapce = callPackage ../applications/editors/lapce {
     inherit (darwin) libobjc;
-    inherit (darwin.apple_sdk.frameworks) Security CoreServices ApplicationServices Carbon AppKit;
   };
 
   lcdproc = callPackage ../servers/monitoring/lcdproc { };
