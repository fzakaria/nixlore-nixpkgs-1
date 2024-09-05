From: "Alistair Grant" <alistairgrant@fastmail.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glamoroustoolkit: Reference zenity directly
Date: Thu, 05 Sep 2024 04:44:08 +0000
Message-ID: <339709.patch.112a0d8d5037@nixpkgs.nixlore.dev>
In-Reply-To: <339709@nixpkgs.nixlore.dev>
References: <339709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339709/commits/112a0d8d5037da90fbba147f7861f03ff5bd6f48
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of `pkgs.gnome.zenity`.

Note that building with:

- `nix-build -E '((import <nixpkgs> {}).callPackage(import ./default.nix) {})'` fails, while
- `nix build '.#glamoroustoolkit'` succeeds
---
 pkgs/development/tools/glamoroustoolkit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
index dc057c7dc700..863411758faf 100644
--- a/pkgs/development/tools/glamoroustoolkit/default.nix
+++ b/pkgs/development/tools/glamoroustoolkit/default.nix
@@ -1,5 +1,5 @@
 { lib
-, pkgs
+, zenity
 , stdenv
 , fetchzip
 , fetchurl
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-preFixup = let
+  preFixup = let
     libPath = lib.makeLibraryPath [
       cairo
       dbus
@@ -87,7 +87,7 @@ preFixup = let
       stdenv.cc.cc.lib
     ];
     binPath = lib.makeBinPath [
-      pkgs.gnome.zenity   # File selection dialog
+      zenity   # File selection dialog
     ];
   in ''
     chmod +x $out/lib/*.so
