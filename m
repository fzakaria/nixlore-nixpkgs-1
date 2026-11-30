From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] kotatogram-desktop: override from materialgram
Date: Mon, 30 Nov 2026 02:27:34 +0000
Message-ID: <595331.patch.82342f16d779@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/82342f16d779066ab29f14b5049188ed96fc8b20
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/kotatogram-desktop/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ko/kotatogram-desktop/package.nix b/pkgs/by-name/ko/kotatogram-desktop/package.nix
index 9c64f305d073..c3ae33d9fb75 100644
--- a/pkgs/by-name/ko/kotatogram-desktop/package.nix
+++ b/pkgs/by-name/ko/kotatogram-desktop/package.nix
@@ -2,17 +2,17 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  telegram-desktop,
+  materialgram,
   withWebkit ? true,
 }:
 
 let
   version = "1.4.9";
 in
-telegram-desktop.override {
+materialgram.override {
   pname = "kotatogram-desktop";
   inherit withWebkit;
-  unwrapped = telegram-desktop.unwrapped.overrideAttrs (old: {
+  unwrapped = materialgram.unwrapped.overrideAttrs (old: {
     pname = "kotatogram-desktop-unwrapped";
     version = "${version}-unstable-2026-10-06";
 
@@ -24,6 +24,8 @@ telegram-desktop.override {
       fetchSubmodules = true;
     };
 
+    patches = [ ];
+
     # Find the Swift SDK overlays needed by the translation provider.
     # Remove after next release
     env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L/usr/lib/swift";
