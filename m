From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kstars: downgrade eigen
Date: Tue, 04 Mar 2025 07:46:19 +0000
Message-ID: <386939.patch.ca64e3b92ef6@nixpkgs.nixlore.dev>
In-Reply-To: <386939@nixpkgs.nixlore.dev>
References: <386939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386939/commits/ca64e3b92ef63610bfacd96b60426ca60d19dec6
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes https://hydra.nixos.org/build/291193847
---
 .../science/astronomy/kstars/default.nix      | 34 ++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/science/astronomy/kstars/default.nix b/pkgs/applications/science/astronomy/kstars/default.nix
index 205981c1b005..d21bdfe76b8d 100644
--- a/pkgs/applications/science/astronomy/kstars/default.nix
+++ b/pkgs/applications/science/astronomy/kstars/default.nix
@@ -3,6 +3,8 @@
   stdenv,
   extra-cmake-modules,
   fetchurl,
+  fetchFromGitLab,
+  fetchpatch,
   kconfig,
   kdoctools,
   kguiaddons,
@@ -35,6 +37,36 @@
   libxisf,
   curl,
 }:
+
+let
+  # reverts 'eigen: 3.4.0 -> 3.4.0-unstable-2022-05-19'
+  # https://github.com/nixos/nixpkgs/commit/d298f046edabc84b56bd788e11eaf7ed72f8171c
+  eigen' = eigen.overrideAttrs (old: rec {
+    version = "3.4.0";
+    src = fetchFromGitLab {
+      owner = "libeigen";
+      repo = "eigen";
+      rev = version;
+      hash = "sha256-1/4xMetKMDOgZgzz3WMxfHUEpmdAm52RqZvz6i0mLEw=";
+    };
+    patches = (old.patches or [ ]) ++ [
+      # Fixes e.g. onnxruntime on aarch64-darwin:
+      # https://hydra.nixos.org/build/248915128/nixlog/1,
+      # originally suggested in https://github.com/NixOS/nixpkgs/pull/258392.
+      #
+      # The patch is from
+      # ["Fix vectorized reductions for Eigen::half"](https://gitlab.com/libeigen/eigen/-/merge_requests/699)
+      # which is two years old,
+      # but Eigen hasn't had a release in two years either:
+      # https://gitlab.com/libeigen/eigen/-/issues/2699.
+      (fetchpatch {
+        url = "https://gitlab.com/libeigen/eigen/-/commit/d0e3791b1a0e2db9edd5f1d1befdb2ac5a40efe0.patch";
+        hash = "sha256-8qiNpuYehnoiGiqy0c3Mcb45pwrmc6W4rzCxoLDSvj0=";
+      })
+    ];
+  });
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "kstars";
   version = "3.7.4";
@@ -68,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     qtdatavis3d
     breeze-icons
     libsecret
-    eigen
+    eigen'
     zlib
     cfitsio
     indi-full
