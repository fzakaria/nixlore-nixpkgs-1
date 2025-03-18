From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-brandy: fix build
Date: Tue, 18 Mar 2025 20:19:49 +0000
Message-ID: <391068.patch.438b4e3b451d@nixpkgs.nixlore.dev>
In-Reply-To: <391068@nixpkgs.nixlore.dev>
References: <391068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391068/commits/438b4e3b451d783a6f4bcf67cdef02d516e2c109
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292743187
---
 pkgs/by-name/ma/matrix-brandy/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/matrix-brandy/package.nix b/pkgs/by-name/ma/matrix-brandy/package.nix
index 13088cec236f..bf9d518783c3 100644
--- a/pkgs/by-name/ma/matrix-brandy/package.nix
+++ b/pkgs/by-name/ma/matrix-brandy/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  libX11,
   SDL,
 }:
 
@@ -17,6 +18,7 @@ stdenv.mkDerivation rec {
   };
 
   buildInputs = [
+    libX11
     SDL
   ];
 
