From: "Sebastian Neubauer" <Sebastian.Neubauer@amd.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] amdvlk: workaround glslang 14 issue
Date: Thu, 17 Oct 2024 09:47:25 +0000
Message-ID: <349246.patch.64d0b8b7013c@nixpkgs.nixlore.dev>
In-Reply-To: <349246@nixpkgs.nixlore.dev>
References: <349246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349246/commits/64d0b8b7013c31cc63d5f75ce985227c3802d9f2
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling shared libraries in glslang broke amdvlk.
Patching glslang locally fixes it.
---
 pkgs/by-name/am/amdvlk/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/am/amdvlk/package.nix b/pkgs/by-name/am/amdvlk/package.nix
index a50e51685f91..c4362b99e164 100644
--- a/pkgs/by-name/am/amdvlk/package.nix
+++ b/pkgs/by-name/am/amdvlk/package.nix
@@ -23,6 +23,8 @@
 let
 
   suffix = if stdenv.system == "x86_64-linux" then "64" else "32";
+  # Fix https://github.com/NixOS/nixpkgs/issues/348903 until the glslang update to 15.0.0 is merged into master
+  glslang_fixed = glslang.overrideAttrs (finalAttrs: oldAttrs: { cmakeFlags = [ ]; });
 
 in
 stdenv.mkDerivation (finalAttrs: {
@@ -59,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       cmake
       directx-shader-compiler
-      glslang
+      glslang_fixed
       ninja
       patchelf
       perl
