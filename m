From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-perl: fix build for 2.24
Date: Fri, 23 Aug 2024 07:48:25 +0000
Message-ID: <336717.patch.3e9455537d4e@nixpkgs.nixlore.dev>
In-Reply-To: <336717@nixpkgs.nixlore.dev>
References: <336717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336717/commits/3e9455537d4ef02b13b2380ea73426a9efedfd94
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c9b9859b302ca19f19b31097ee2b00380c3a44d)
---
 pkgs/tools/package-management/nix/nix-perl.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/nix-perl.nix b/pkgs/tools/package-management/nix/nix-perl.nix
index 8fc2657657af..7043b3c11c26 100644
--- a/pkgs/tools/package-management/nix/nix-perl.nix
+++ b/pkgs/tools/package-management/nix/nix-perl.nix
@@ -8,7 +8,6 @@
 , boost
 , autoreconfHook
 , autoconf-archive
-, nlohmann_json
 , xz
 , Security
 , meson
@@ -18,6 +17,7 @@
 
 let
   atLeast223 = lib.versionAtLeast nix.version "2.23";
+  atLeast224 = lib.versionAtLeast nix.version "2.24";
 
   mkConfigureOption = { mesonOption, autoconfOption, value }:
     let
@@ -30,7 +30,14 @@ in stdenv.mkDerivation (finalAttrs: {
   pname = "nix-perl";
   inherit (nix) version src;
 
-  postUnpack = "sourceRoot=$sourceRoot/perl";
+  postUnpack = "sourceRoot=$sourceRoot/${lib.optionalString atLeast224 "src"}/perl";
+
+  # TODO: Remove this once the nix build also uses meson
+  postPatch = lib.optionalString atLeast224 ''
+    substituteInPlace lib/Nix/Store.xs \
+      --replace-fail 'config-util.hh' 'nix/config.h' \
+      --replace-fail 'config-store.hh' 'nix/config.h'
+  '';
 
   buildInputs = [
     boost
