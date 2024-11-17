From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ghc_filesystem: pin apple-sdk to v11
Date: Sun, 17 Nov 2024 16:17:56 +0000
Message-ID: <356746.patch.05bb28b8323a@nixpkgs.nixlore.dev>
In-Reply-To: <356746@nixpkgs.nixlore.dev>
References: <356746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356746/commits/05bb28b8323a97e0f175ad688609d40fe428d3fc
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build failure on x86_64-darwin that appeared in
https://hydra.nixos.org/build/275198284

(cherry picked from commit 0e4fabb152cc48f59dda37f3357f22505e5117ed)
---
 pkgs/by-name/gh/ghc_filesystem/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghc_filesystem/package.nix b/pkgs/by-name/gh/ghc_filesystem/package.nix
index d8faf639baea..03e51ec62f26 100644
--- a/pkgs/by-name/gh/ghc_filesystem/package.nix
+++ b/pkgs/by-name/gh/ghc_filesystem/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, cmake, fetchFromGitHub }:
+{ stdenv, lib, apple-sdk_11, cmake, fetchFromGitHub }:
 
 stdenv.mkDerivation rec {
   pname = "filesystem";
@@ -13,6 +13,8 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
 
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11;
+
   meta = with lib; {
     description = "header-only single-file C++ std::filesystem compatible helper library";
     homepage = "https://github.com/gulrak/filesystem";
