From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] ayugram-desktop: override from materialgram
Date: Mon, 30 Nov 2026 02:27:33 +0000
Message-ID: <595331.patch.22c65c57040f@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/22c65c57040faec0a4414f844b6ad6b0e7396015
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ay/ayugram-desktop/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ay/ayugram-desktop/package.nix b/pkgs/by-name/ay/ayugram-desktop/package.nix
index bd62effd801f..dfbc83d86c86 100644
--- a/pkgs/by-name/ay/ayugram-desktop/package.nix
+++ b/pkgs/by-name/ay/ayugram-desktop/package.nix
@@ -3,14 +3,14 @@
   stdenv,
   fetchFromGitHub,
   nix-update-script,
-  telegram-desktop,
+  materialgram,
   withWebkit ? true,
 }:
 
-telegram-desktop.override {
+materialgram.override {
   pname = "ayugram-desktop";
   inherit withWebkit;
-  unwrapped = telegram-desktop.unwrapped.overrideAttrs (
+  unwrapped = materialgram.unwrapped.overrideAttrs (
     finalAttrs: previousAttrs: {
       pname = "ayugram-desktop-unwrapped";
       version = "7.2.9";
@@ -23,6 +23,8 @@ telegram-desktop.override {
         fetchSubmodules = true;
       };
 
+      patches = [ ];
+
       # Find the Swift SDK overlays needed by the translation provider.
       # Remove after next release
       env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-L/usr/lib/swift";
