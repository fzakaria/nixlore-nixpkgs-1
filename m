From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brlcad: 7.38.2 -> 7.42.2
Date: Sun, 08 Dec 2024 19:45:26 +0000
Message-ID: <363344.patch.d7ab7621c824@nixpkgs.nixlore.dev>
In-Reply-To: <363344@nixpkgs.nixlore.dev>
References: <363344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363344/commits/d7ab7621c824a74685fb0e1e9c41517f8d0ad3a8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BRL-CAD/brlcad/compare/rel-7-38-2...rel-7-42-2

Changelog: https://github.com/BRL-CAD/brlcad/releases/tag/rel-7-42-2
---
 pkgs/by-name/br/brlcad/package.nix | 83 ++++++++++++++++++++----------
 1 file changed, 56 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
index 9b4212bd8d0b..51be4643b7e1 100644
--- a/pkgs/by-name/br/brlcad/package.nix
+++ b/pkgs/by-name/br/brlcad/package.nix
@@ -2,68 +2,97 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
+
+  # nativeBuildInputs
   cmake,
+  gitMinimal,
+  lemon,
+  re2c,
+
+  # buildInputs
   fontconfig,
-  libx11,
-  libxi,
+  libX11,
+  libXi,
   freetype,
   libgbm,
+  tcl,
 }:
 
-stdenv.mkDerivation rec {
+let
+  # https://github.com/BRL-CAD/brlcad/blob/rel-7-42-2/CMakeLists.txt#L234
+  bext = fetchFromGitHub {
+    owner = "BRL-CAD";
+    repo = "bext";
+    rev = "f9074f84c87605f89d912069cee1b1e710ead635";
+    fetchSubmodules = true;
+    hash = "sha256-jCBw4aDk/bmz2Woe9qIA88mgLRRZSu7zDYM5pi3MbP8=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "brlcad";
-  version = "7.38.2";
+  version = "7.42.2";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "BRL-CAD";
     repo = "brlcad";
-    tag = "rel-${lib.replaceStrings [ "." ] [ "-" ] version}";
-    hash = "sha256-23UTeH4gY2x/QGYZ64glAkf6LmsXBAppIOHgoUdxgpo=";
+    tag = "rel-${lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version}";
+    leaveDotGit = true;
+    # hash = "sha256-smsCbUWlAfO9xyT8Bz/vLRkTJuehF9xANrP8bT//t18=";
+    hash = "sha256-rLa1eHfBhNpVeYAjHUe1LjZ4a0VYc+Nh1RNAjZQpKug=";
   };
 
-  patches = [
-    # This commit was bringing an impurity in the rpath resulting in:
-    # RPATH of binary /nix/store/rq2hjvfgq2nvh5zxch51ij34rqqdpark-brlcad-7.38.0/bin/tclsh contains a forbidden reference to /build/
-    (fetchpatch {
-      url = "https://github.com/BRL-CAD/brlcad/commit/fbdbf042b2db4c7d46839a17bbf4985cdb81f0ae.patch";
-      revert = true;
-      hash = "sha256-Wfihd7TLkE8aOpLdDtYmhhd7nZijiVGh1nbUjWr/BjQ=";
-    })
-  ];
+  # patches = [
+  #   # This commit was bringing an impurity in the rpath resulting in:
+  #   # RPATH of binary /nix/store/rq2hjvfgq2nvh5zxch51ij34rqqdpark-brlcad-7.38.0/bin/tclsh contains a forbidden reference to /build/
+  #   (fetchpatch {
+  #     url = "https://github.com/BRL-CAD/brlcad/commit/fbdbf042b2db4c7d46839a17bbf4985cdb81f0ae.patch";
+  #     revert = true;
+  #     hash = "sha256-Wfihd7TLkE8aOpLdDtYmhhd7nZijiVGh1nbUjWr/BjQ=";
+  #   })
+  # ];
 
   nativeBuildInputs = [
     cmake
+    gitMinimal
+    lemon
+    re2c
   ];
 
   buildInputs = [
     fontconfig
-    libx11
-    libxi
     freetype
+    libX11
+    libXi
     libgbm
+    tcl
   ];
 
   cmakeFlags = [
-    "-DBRLCAD_ENABLE_STRICT=OFF"
+    (lib.cmakeBool "BRLCAD_ENABLE_STRICT" false)
+    (lib.cmakeFeature "BRLCAD_EXT_SOURCE_DIR" "${bext}")
   ];
 
-  env.NIX_CFLAGS_COMPILE = toString [
-    # Needed with GCC 12
-    "-Wno-error=array-bounds"
-  ];
+  # env.NIX_CFLAGS_COMPILE = toString [
+  #   # Needed with GCC 12
+  #   "-Wno-error=array-bounds"
+  # ];
 
   meta = {
     homepage = "https://brlcad.org";
     description = "BRL-CAD is a powerful cross-platform open source combinatorial solid modeling system";
-    changelog = "https://github.com/BRL-CAD/brlcad/releases/tag/${lib.removePrefix "refs/tags/" src.rev}";
+    changelog = "https://github.com/BRL-CAD/brlcad/releases/tag/${finalAttrs.tag}";
     license = with lib.licenses; [
       lgpl21
       bsd2
     ];
     maintainers = with lib.maintainers; [ GaetanLepage ];
     platforms = lib.platforms.linux;
-    # error Exactly one of ON_LITTLE_ENDIAN or ON_BIG_ENDIAN should be defined.
-    broken = stdenv.system == "aarch64-linux";
+    badPlatforms = [
+      # error Exactly one of ON_LITTLE_ENDIAN or ON_BIG_ENDIAN should be defined.
+      "aarch64-linux"
+    ];
   };
-}
+})
