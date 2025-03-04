From: "Wulfsta" <wulfstawulfsta@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libfive: revert eigen to fix build
Date: Tue, 04 Mar 2025 05:37:00 +0000
Message-ID: <386914.patch.3ac60dd3f9e0@nixpkgs.nixlore.dev>
In-Reply-To: <386914@nixpkgs.nixlore.dev>
References: <386914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386914/commits/3ac60dd3f9e03f8c0c07c14b68ba495f586776de
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/libfive/default.nix | 29 ++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libfive/default.nix b/pkgs/development/libraries/libfive/default.nix
index a6d7304524db..dbb9fc8109ce 100644
--- a/pkgs/development/libraries/libfive/default.nix
+++ b/pkgs/development/libraries/libfive/default.nix
@@ -3,6 +3,8 @@
   stdenv,
   wrapQtAppsHook,
   fetchFromGitHub,
+  fetchFromGitLab,
+  fetchpatch,
   unstableGitUpdater,
   cmake,
   ninja,
@@ -36,7 +38,32 @@ stdenv.mkDerivation {
     python.pkgs.pythonImportsCheckHook
   ];
   buildInputs = [
-    eigen
+    # reverts 'eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19'
+    # https://github.com/nixos/nixpkgs/commit/d298f046edabc84b56bd788e11eaf7ed72f8171c
+    (eigen.overrideAttrs (old: rec {
+      version = "3.4.0";
+      src = fetchFromGitLab {
+        owner = "libeigen";
+        repo = "eigen";
+        rev = version;
+        hash = "sha256-1/4xMetKMDOgZgzz3WMxfHUEpmdAm52RqZvz6i0mLEw=";
+      };
+      patches = (old.patches or [ ]) ++ [
+        # Fixes e.g. onnxruntime on aarch64-darwin:
+        # https://hydra.nixos.org/build/248915128/nixlog/1,
+        # originally suggested in https://github.com/NixOS/nixpkgs/pull/258392.
+        #
+        # The patch is from
+        # ["Fix vectorized reductions for Eigen::half"](https://gitlab.com/libeigen/eigen/-/merge_requests/699)
+        # which is two years old,
+        # but Eigen hasn't had a release in two years either:
+        # https://gitlab.com/libeigen/eigen/-/issues/2699.
+        (fetchpatch {
+          url = "https://gitlab.com/libeigen/eigen/-/commit/d0e3791b1a0e2db9edd5f1d1befdb2ac5a40efe0.patch";
+          hash = "sha256-8qiNpuYehnoiGiqy0c3Mcb45pwrmc6W4rzCxoLDSvj0=";
+        })
+      ];
+    }))
     zlib
     libpng
     boost
