From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] libtiff: just disable lerc for static builds
Date: Sun, 09 Feb 2025 17:41:37 +0000
Message-ID: <380680.patch.2439ae5b91e2@nixpkgs.nixlore.dev>
In-Reply-To: <380680@nixpkgs.nixlore.dev>
References: <380680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380680/commits/2439ae5b91e27d188175edf79bed4629f9e322d7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There isn't really another feasible option here.  Maybe one day build
systems will have figured out how to handle this, but it isn't going
to be soon.
---
 pkgs/by-name/li/libtiff/package.nix | 30 +++++++++++++++++------------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/li/libtiff/package.nix b/pkgs/by-name/li/libtiff/package.nix
index 49d39705ef79..7dea25c62d01 100644
--- a/pkgs/by-name/li/libtiff/package.nix
+++ b/pkgs/by-name/li/libtiff/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   nix-update-script,
 
   cmake,
@@ -17,6 +16,17 @@
   zlib,
   zstd,
 
+  # Because lerc is C++ and static libraries don't track dependencies,
+  # that every downstream dependent of libtiff has to link with a C++
+  # compiler, or the C++ standard library won't be linked, resulting
+  # in undefined symbol errors.  Without systematic support for this
+  # in build systems, fixing this would require modifying the build
+  # system of every libtiff user.  Hopefully at some point build
+  # systems will figure this out, and then we can enable this.
+  #
+  # See https://github.com/mesonbuild/meson/issues/14234
+  withLerc ? !stdenv.hostPlatform.isStatic,
+
   # for passthru.tests
   libgeotiff,
   python3Packages,
@@ -43,13 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     # libc++abi 11 has an `#include <version>`, this picks up files name
     # `version` in the project's include paths
     ./rename-version.patch
-
-    # https://gitlab.com/libtiff/libtiff/-/merge_requests/685
-    (fetchpatch {
-      name = "static.patch";
-      url = "https://gitlab.com/libtiff/libtiff/-/commit/e6f3d60187a699507d6c85c5c63a8f258d8b8ebc.patch";
-      hash = "sha256-TZE7nyOPojxnR9/jiZbv2LgKS2Yz+Db9lbLgeefrQsc=";
-    })
   ];
 
   postPatch = ''
@@ -80,10 +83,13 @@ stdenv.mkDerivation (finalAttrs: {
     sphinx
   ];
 
-  buildInputs = [
-    lerc
-    zstd
-  ];
+  buildInputs =
+    [
+      zstd
+    ]
+    ++ lib.optionals withLerc [
+      lerc
+    ];
 
   # TODO: opengl support (bogus configure detection)
   propagatedBuildInputs = [
