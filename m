From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinentry-mac: clean up buildInputs
Date: Wed, 04 Dec 2024 19:53:23 +0000
Message-ID: <361859.patch.6a763180056c@nixpkgs.nixlore.dev>
In-Reply-To: <361859@nixpkgs.nixlore.dev>
References: <361859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361859/commits/6a763180056ca2e540dfbbafc80ddf9c2fbb5dd9
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/pinentry/mac.nix | 3 ---
 pkgs/top-level/all-packages.nix      | 4 +---
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/tools/security/pinentry/mac.nix b/pkgs/tools/security/pinentry/mac.nix
index 9d6d4e910360..a6c8395b0a56 100644
--- a/pkgs/tools/security/pinentry/mac.nix
+++ b/pkgs/tools/security/pinentry/mac.nix
@@ -4,12 +4,10 @@
 , autoreconfHook
 , libassuan
 , libgpg-error
-, libiconv
 , makeBinaryWrapper
 , texinfo
 , common-updater-scripts
 , writers
-, Cocoa
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +38,6 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   nativeBuildInputs = [ autoreconfHook makeBinaryWrapper texinfo ];
-  buildInputs = [ libassuan libgpg-error libiconv Cocoa ];
 
   configureFlags = [
     "--enable-maintainer-mode"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bb4126e3f906..5c3b31b6e252 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4863,9 +4863,7 @@ with pkgs;
     pinentry-tty
     pinentry-all;
 
-  pinentry_mac = callPackage ../tools/security/pinentry/mac.nix {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
+  pinentry_mac = callPackage ../tools/security/pinentry/mac.nix { };
 
   pingu = callPackage ../tools/networking/pingu {
     buildGoModule = buildGo122Module;
