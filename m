From: "Alistair Grant" <alistairgrant@fastmail.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glamoroustoolkit: 1.1.2 -> 1.1.4
Date: Sat, 12 Oct 2024 13:21:05 +0000
Message-ID: <348089.patch.5fa88a50d567@nixpkgs.nixlore.dev>
In-Reply-To: <348089@nixpkgs.nixlore.dev>
References: <348089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348089/commits/5fa88a50d56702472b360cf053d55a9aa448587f
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream build of the GlamorousToolkit VM has been modified to use a
more recent version of patchelf (0.17.2), removing the need to use
patchelf 0.11 in the Nix build.
---
 pkgs/development/tools/glamoroustoolkit/default.nix | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
index 9f44b7493318..3fb6aed7f031 100644
--- a/pkgs/development/tools/glamoroustoolkit/default.nix
+++ b/pkgs/development/tools/glamoroustoolkit/default.nix
@@ -28,23 +28,16 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "glamoroustoolkit";
-  version = "1.1.2";
+  version = "1.1.4";
 
   src = fetchzip {
     url = "https://github.com/feenkcom/gtoolkit-vm/releases/download/v${finalAttrs.version}/GlamorousToolkit-x86_64-unknown-linux-gnu.zip";
     stripRoot = false;
-    hash = "sha256-C48zAKkkOIHe7ggjtjBVLbfCVRdY6BJGqdvTI/rCfns=";
+    hash = "sha256-/p/oCE1fmlPjy1Xg36rsczZ74L0M7qWsdcFm6cHPVVY=";
   };
 
   nativeBuildInputs = [
     wrapGAppsHook3
-    (patchelf.overrideAttrs (old: {
-      version = "0.11";
-      src = fetchurl {
-        url = "https://nixos.org/releases/patchelf/patchelf-0.11/patchelf-0.11.tar.bz2";
-        sha256 = "16ms3ijcihb88j3x6cl8cbvhia72afmfcphczb9cfwr0gbc22chx";
-      };
-    }))
   ];
 
   sourceRoot = ".";
