From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ftjam: drop
Date: Thu, 02 Jan 2025 11:26:37 +0000
Message-ID: <370198.patch.7480f0a44708@nixpkgs.nixlore.dev>
In-Reply-To: <370198@nixpkgs.nixlore.dev>
References: <370198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370198/commits/7480f0a44708856d54dac11685adbb14e5a947d9
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ft/ftjam/package.nix | 117 ------------------------------
 pkgs/top-level/aliases.nix        |   1 +
 2 files changed, 1 insertion(+), 117 deletions(-)
 delete mode 100644 pkgs/by-name/ft/ftjam/package.nix

diff --git a/pkgs/by-name/ft/ftjam/package.nix b/pkgs/by-name/ft/ftjam/package.nix
deleted file mode 100644
index b78215472a7c..000000000000
--- a/pkgs/by-name/ft/ftjam/package.nix
+++ /dev/null
@@ -1,117 +0,0 @@
-{
-  lib,
-  bison,
-  buildPackages,
-  fetchurl,
-  installShellFiles,
-  pkgsBuildTarget,
-  stdenv,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ftjam";
-  version = "2.5.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/freetype/ftjam/${finalAttrs.version}/ftjam-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-6JdzUAqSkS3pGOn+v/q+S2vOedaa8ZRDX04DK4ptZqM=";
-  };
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  nativeBuildInputs = [
-    bison
-    installShellFiles
-  ];
-
-  # Doesn't understand how to cross compile once bootstrapped, so we'll just use
-  # the Makefile for the bootstrapping portion
-  configurePlatforms = [
-    "build"
-    "target"
-  ];
-
-  configureFlags = [
-    "CC=${buildPackages.stdenv.cc.targetPrefix}cc"
-    "--host=${stdenv.buildPlatform.config}"
-  ];
-
-  makeFlags = [
-    "CC=${buildPackages.stdenv.cc.targetPrefix}cc"
-  ];
-
-  env = {
-    LOCATE_TARGET = "bin.unix";
-    # Jam uses c89 conventions
-    NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-std=c89";
-  };
-
-  enableParallelBuilding = true;
-
-  strictDeps = true;
-
-  # Jambase expects ar to have flags.
-  preConfigure = ''
-    export AR="$AR rc"
-  '';
-
-  # When cross-compiling, we need to set the preprocessor macros
-  # OSMAJOR/OSMINOR/OSPLAT to the values from the target platform, not the host
-  # platform. This looks a little ridiculous because the vast majority of build
-  # tools don't embed target-specific information into their binary, but in this
-  # case we behave more like a compiler than a make(1)-alike.
-  postPatch =
-    ''
-      substituteInPlace Jamfile \
-        --replace "strip" "${stdenv.cc.targetPrefix}strip"
-    ''
-    + lib.optionalString (stdenv.hostPlatform != stdenv.targetPlatform) ''
-      cat >>jam.h <<EOF
-      #undef OSMAJOR
-      #undef OSMINOR
-      #undef OSPLAT
-      $(
-         ${pkgsBuildTarget.targetPackages.stdenv.cc}/bin/${pkgsBuildTarget.targetPackages.stdenv.cc.targetPrefix}cc -E -dM jam.h | grep -E '^#define (OSMAJOR|OSMINOR|OSPLAT) '
-      )
-      EOF
-    '';
-
-  buildPhase = ''
-    runHook preBuild
-    make $makeFlags jam0
-    ./jam0 -j$NIX_BUILD_CORES -sCC=${buildPackages.stdenv.cc.targetPrefix}cc jambase.c
-    ./jam0 -j$NIX_BUILD_CORES
-    runHook postBuild
-  '';
-
-  # The configure script does not recognize --docdir; because of it, the outputs
-  # can't be split
-  installPhase = ''
-    runHook preInstall
-
-    installBin bin.unix/jam
-    install -Dm644 -t ''${!outputDoc}/share/doc/jam-${finalAttrs.version}/ *.html
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    tests.version = testers.testVersion {
-      package = finalAttrs.finalPackage;
-      command = "jam -v";
-    };
-  };
-
-  meta = {
-    homepage = "https://freetype.org/jam/";
-    description = "FreeType's enhanced, backwards-compatible Jam clone";
-    license = lib.licenses.free;
-    mainProgram = "jam";
-    maintainers = with lib.maintainers; [
-      impl
-      AndersonTorres
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9ae158a5ae5a..6aac8c31ec29 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -409,6 +409,7 @@ mapAliases {
   framework-system-tools = framework-tool; # added 2023-12-09
   francis = kdePackages.francis; # added 2024-07-13
   frostwire = throw "frostwire was removed, as it was broken due to reproducibility issues, use `frostwire-bin` package instead."; # added 2024-05-17
+  ftjam = throw "ftjam was removed, as it hasn't been updated since 2007 and fails to build"; # added 2025-01-02
   fuse2fs = if stdenv.hostPlatform.isLinux then e2fsprogs.fuse2fs else null; # Added 2022-03-27 preserve, reason: convenience, arch has a package named fuse2fs too.
   fuse-common = throw "fuse-common was removed, because the udev rule was early included by systemd-udevd and the config is done by NixOS module `programs.fuse`"; # added 2024-09-29
   futuresql = libsForQt5.futuresql; # added 2023-11-11
