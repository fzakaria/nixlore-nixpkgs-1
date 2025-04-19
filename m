From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] moltenvk: get libc++ headers on Darwin from stdenv.cc.libcxx
Date: Sat, 19 Apr 2025 17:01:40 +0000
Message-ID: <400125.patch.6240fd3f5b64@nixpkgs.nixlore.dev>
In-Reply-To: <400125@nixpkgs.nixlore.dev>
References: <400125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400125/commits/6240fd3f5b642e4f68c4e8bbccdb64e565998b7e
X-GitHub-Login: khabdrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/moltenvk/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/moltenvk/package.nix b/pkgs/by-name/mo/moltenvk/package.nix
index d758e2915773..6651f2298a2d 100644
--- a/pkgs/by-name/mo/moltenvk/package.nix
+++ b/pkgs/by-name/mo/moltenvk/package.nix
@@ -6,7 +6,6 @@
   gitUpdater,
   apple-sdk_15,
   cereal,
-  libcxx,
   glslang,
   spirv-cross,
   spirv-headers,
@@ -103,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_CFLAGS_COMPILE = toString (
     [
-      "-isystem ${lib.getDev libcxx}/include/c++/v1"
+      "-isystem ${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
       "-I${lib.getDev spirv-cross}/include/spirv_cross"
       "-I${lib.getDev spirv-headers}/include/spirv/unified1"
 
