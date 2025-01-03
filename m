From: "ghpzin" <ghpzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: guile-lzlib
Date: Fri, 03 Jan 2025 15:19:52 +0000
Message-ID: <369147.c2569388338@nixpkgs.nixlore.dev>
In-Reply-To: <369147@nixpkgs.nixlore.dev>
References: <369147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369147#issuecomment-2569388338
X-GitHub-Login: ghpzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably need to either switch to `"unstable"` version with current repo state or pull patch from this upstream commit for gcc14 support:
https://notabug.org/guile-lzlib/guile-lzlib/commit/3fd524d1f0e0b9beeca53c514620b970a762e3da

Tested and it at least passes tests with this:
```diff
diff --git a/pkgs/by-name/gu/guile-lzlib/package.nix b/pkgs/by-name/gu/guile-lzlib/package.nix
index faefb69bc2..af6eec44f9 100644
--- a/pkgs/by-name/gu/guile-lzlib/package.nix
+++ b/pkgs/by-name/gu/guile-lzlib/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   texinfo,
   lzlib,
+  fetchpatch,
 }:

 stdenv.mkDerivation rec {
@@ -31,6 +32,14 @@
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
```
I can PR if nobody else does, but not sure how to test at least its' basic functionality (by building `guix` or something else that depends on it ?)

edit: PR #370813
