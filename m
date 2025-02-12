From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcdr: fix build
Date: Wed, 12 Feb 2025 16:54:53 +0000
Message-ID: <381505.patch.d6fccd0e8cf9@nixpkgs.nixlore.dev>
In-Reply-To: <381505@nixpkgs.nixlore.dev>
References: <381505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381505/commits/d6fccd0e8cf9a1af188fadd0c13b687d71d892ed
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This hack hasn't been necessary since libcdr 0.0.9 or 0.1.0, and now
breaks the build with ICU 76.
---
 pkgs/development/libraries/libcdr/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/libcdr/default.nix b/pkgs/development/libraries/libcdr/default.nix
index f19b3d7b53df..482d544225b9 100644
--- a/pkgs/development/libraries/libcdr/default.nix
+++ b/pkgs/development/libraries/libcdr/default.nix
@@ -15,8 +15,6 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  CXXFLAGS="--std=gnu++0x"; # For c++11 constants in lcms2.h
-
   enableParallelBuilding = true;
 
   meta = {
