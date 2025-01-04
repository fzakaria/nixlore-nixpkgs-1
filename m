From: "ghpzin" <ghpzin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] guile-lzlib: fix build with gcc14
Date: Sat, 04 Jan 2025 10:00:52 +0000
Message-ID: <370813.patch.dec7bc2511a4@nixpkgs.nixlore.dev>
In-Reply-To: <370813@nixpkgs.nixlore.dev>
References: <370813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370813/commits/dec7bc2511a47cee42288ff3bf8e2bf5da334e68
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add patch from upstream commit fixing build with gcc14:
https://notabug.org/guile-lzlib/guile-lzlib/commit/3fd524d1f0e0b9beeca53c514620b970a762e3da.patch
---
 pkgs/by-name/gu/guile-lzlib/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gu/guile-lzlib/package.nix b/pkgs/by-name/gu/guile-lzlib/package.nix
index faefb69bc265..af6eec44f9ec 100644
--- a/pkgs/by-name/gu/guile-lzlib/package.nix
+++ b/pkgs/by-name/gu/guile-lzlib/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   texinfo,
   lzlib,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation rec {
@@ -31,6 +32,14 @@ stdenv.mkDerivation rec {
     lzlib
   ];
 
+  patches = [
+    # fix support for gcc14
+    (fetchpatch {
+      url = "https://notabug.org/guile-lzlib/guile-lzlib/commit/3fd524d1f0e0b9beeca53c514620b970a762e3da.patch";
+      hash = "sha256-I1SSdygNixjx5LL/UPOgEGLILWWYKKfOGoCvXM5Sp/E=";
+    })
+  ];
+
   makeFlags = [ "GUILE_AUTO_COMPILE=0" ];
 
   # tests fail on darwin
