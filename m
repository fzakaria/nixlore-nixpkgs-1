From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnum4: use `finalAttrs` idiom
Date: Tue, 17 Jun 2025 07:33:48 +0000
Message-ID: <417460.patch.434fce63ce93@nixpkgs.nixlore.dev>
In-Reply-To: <417460@nixpkgs.nixlore.dev>
References: <417460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417460/commits/434fce63ce93e1acd02d1ac9c1aa54f853e7161b
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Acid Bong <acidbong@tilde.club>
---
 pkgs/by-name/gn/gnum4/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnum4/package.nix b/pkgs/by-name/gn/gnum4/package.nix
index 9e68eff198ec..61c9b85c2b3d 100644
--- a/pkgs/by-name/gn/gnum4/package.nix
+++ b/pkgs/by-name/gn/gnum4/package.nix
@@ -9,12 +9,12 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "gnum4";
   version = "1.4.20";
 
   src = fetchurl {
-    url = "mirror://gnu/m4/m4-${version}.tar.bz2";
+    url = "mirror://gnu/m4/m4-${finalAttrs.version}.tar.bz2";
     hash = "sha256-rGmJ7l0q7YFzl4BjDMLOCX4qZUb+uWpKVNs31GoUUuQ=";
   };
 
@@ -68,4 +68,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 
-}
+})
