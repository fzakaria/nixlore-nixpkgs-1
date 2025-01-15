From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19
Date: Wed, 15 Jan 2025 06:11:49 +0000
Message-ID: <373940.patch.2c1449f5496d@nixpkgs.nixlore.dev>
In-Reply-To: <373940@nixpkgs.nixlore.dev>
References: <373940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373940/commits/2c1449f5496dda2adac201db6fbbdcc83be98445
X-GitHub-Login: pitkling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fast forward to a version required by onnxruntime.

(cherry picked until PR #364362 is merged)
---
 pkgs/development/libraries/eigen/default.nix | 23 ++++----------------
 1 file changed, 4 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/libraries/eigen/default.nix b/pkgs/development/libraries/eigen/default.nix
index e612add0c7b1..8fe840bea596 100644
--- a/pkgs/development/libraries/eigen/default.nix
+++ b/pkgs/development/libraries/eigen/default.nix
@@ -2,37 +2,22 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   cmake,
 }:
 
 stdenv.mkDerivation rec {
   pname = "eigen";
-  version = "3.4.0";
+  version = "3.4.0-unstable-2022-05-19";
 
   src = fetchFromGitLab {
     owner = "libeigen";
-    repo = pname;
-    rev = version;
-    hash = "sha256-1/4xMetKMDOgZgzz3WMxfHUEpmdAm52RqZvz6i0mLEw=";
+    repo = "eigen";
+    rev = "e7248b26a1ed53fa030c5c459f7ea095dfd276ac";
+    hash = "sha256-uQ1YYV3ojbMVfHdqjXRyUymRPjJZV3WHT36PTxPRius=";
   };
 
   patches = [
     ./include-dir.patch
-
-    # Fixes e.g. onnxruntime on aarch64-darwin:
-    # https://hydra.nixos.org/build/248915128/nixlog/1,
-    # originally suggested in https://github.com/NixOS/nixpkgs/pull/258392.
-    #
-    # The patch is from
-    # ["Fix vectorized reductions for Eigen::half"](https://gitlab.com/libeigen/eigen/-/merge_requests/699)
-    # which is two years old,
-    # but Eigen hasn't had a release in two years either:
-    # https://gitlab.com/libeigen/eigen/-/issues/2699.
-    (fetchpatch {
-      url = "https://gitlab.com/libeigen/eigen/-/commit/d0e3791b1a0e2db9edd5f1d1befdb2ac5a40efe0.patch";
-      hash = "sha256-8qiNpuYehnoiGiqy0c3Mcb45pwrmc6W4rzCxoLDSvj0=";
-    })
   ];
 
   nativeBuildInputs = [ cmake ];
