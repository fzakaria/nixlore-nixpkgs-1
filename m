From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] dark-mode-notify: remove code for macOS < 11
Date: Sat, 04 Jan 2025 22:10:57 +0000
Message-ID: <370995.patch.8c4e57cf821d@nixpkgs.nixlore.dev>
In-Reply-To: <370995@nixpkgs.nixlore.dev>
References: <370995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370995/commits/8c4e57cf821d1b2d422b7bca82ee1ecaba66431e
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dark-mode-notify/package.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/pkgs/by-name/da/dark-mode-notify/package.nix b/pkgs/by-name/da/dark-mode-notify/package.nix
index e749b0769c7f..0896b72bf3fe 100644
--- a/pkgs/by-name/da/dark-mode-notify/package.nix
+++ b/pkgs/by-name/da/dark-mode-notify/package.nix
@@ -5,7 +5,6 @@
   swift,
   swiftpm,
   swiftPackages,
-  darwin,
 }:
 
 # Use the same stdenv, including clang, as Swift itself
@@ -26,18 +25,12 @@ swiftPackages.stdenv.mkDerivation (final: {
     swiftpm
   ];
 
-  buildInputs = with darwin.apple_sdk.frameworks; [
-    Foundation
-    Cocoa
-  ];
-
   makeFlags = [ "prefix=$(out)" ];
 
   meta = {
     description = "Run a script whenever dark mode changes in macOS";
     homepage = "https://github.com/bouk/dark-mode-notify";
-    # Doesn't build on x86_64 because of some CoreGraphics issue, even with SDK 11.0
-    platforms = [ "aarch64-darwin" ];
+    platforms = lib.platforms.darwin;
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ YorikSar ];
     mainProgram = "dark-mode-notify";
