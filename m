From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] Move nix/2_26 -> nix/vendor/2_26
Date: Sun, 16 Mar 2025 20:12:44 +0000
Message-ID: <390479.patch.101239197c1c@nixpkgs.nixlore.dev>
In-Reply-To: <390479@nixpkgs.nixlore.dev>
References: <390479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390479/commits/101239197c1c9b2bdcab0ff34a28849c5d833cb0
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 56515d0f7783cd0dbd5e4a4919bd925da4a7cbf5)
---
 .../package-management/nix/2_26/.version      |   1 -
 .../nix/2_26/componentized.nix                |  56 ---
 .../nix/2_26/dependencies.nix                 |  50 ---
 .../nix/2_26/doc/manual/package.nix           |  75 ----
 .../nix/2_26/packaging/components.nix         | 389 ------------------
 .../nix/2_26/packaging/everything.nix         | 242 -----------
 .../package-management/nix/2_26/source.json   |   6 -
 .../2_26/src/external-api-docs/package.nix    |  56 ---
 .../2_26/src/internal-api-docs/package.nix    |  52 ---
 .../nix/2_26/src/libcmd/package.nix           |  76 ----
 .../nix/2_26/src/libexpr-c/package.nix        |  46 ---
 .../2_26/src/libexpr-test-support/package.nix |  50 ---
 .../nix/2_26/src/libexpr-tests/package.nix    |  78 ----
 .../nix/2_26/src/libexpr/package.nix          |  95 -----
 .../2_26/src/libfetchers-tests/package.nix    |  76 ----
 .../nix/2_26/src/libfetchers/package.nix      |  48 ---
 .../nix/2_26/src/libflake-c/package.nix       |  48 ---
 .../nix/2_26/src/libflake-tests/package.nix   |  79 ----
 .../nix/2_26/src/libflake/package.nix         |  47 ---
 .../nix/2_26/src/libmain-c/package.nix        |  50 ---
 .../nix/2_26/src/libmain/package.nix          |  44 --
 .../nix/2_26/src/libstore-c/package.nix       |  46 ---
 .../src/libstore-test-support/package.nix     |  50 ---
 .../nix/2_26/src/libstore-tests/package.nix   |  95 -----
 .../nix/2_26/src/libstore/package.nix         |  92 -----
 .../nix/2_26/src/libutil-c/package.nix        |  44 --
 .../2_26/src/libutil-test-support/package.nix |  48 ---
 .../nix/2_26/src/libutil-tests/package.nix    |  78 ----
 .../nix/2_26/src/libutil/package.nix          |  70 ----
 .../nix/2_26/src/nix/package.nix              | 102 -----
 .../nix/2_26/src/perl/package.nix             |  82 ----
 .../nix/2_26/tests/functional/package.nix     | 105 -----
 .../nix/vendor/2_26/.version                  |   1 +
 .../nix/vendor/2_26/componentized.nix         |  56 +++
 .../nix/vendor/2_26/dependencies.nix          |  50 +++
 .../nix/vendor/2_26/doc/manual/package.nix    |  75 ++++
 .../nix/vendor/2_26/packaging/components.nix  | 389 ++++++++++++++++++
 .../nix/vendor/2_26/packaging/everything.nix  | 242 +++++++++++
 .../nix/vendor/2_26/source.json               |   6 +
 .../2_26/src/external-api-docs/package.nix    |  56 +++
 .../2_26/src/internal-api-docs/package.nix    |  52 +++
 .../nix/vendor/2_26/src/libcmd/package.nix    |  76 ++++
 .../nix/vendor/2_26/src/libexpr-c/package.nix |  46 +++
 .../2_26/src/libexpr-test-support/package.nix |  50 +++
 .../vendor/2_26/src/libexpr-tests/package.nix |  78 ++++
 .../nix/vendor/2_26/src/libexpr/package.nix   |  95 +++++
 .../2_26/src/libfetchers-tests/package.nix    |  76 ++++
 .../vendor/2_26/src/libfetchers/package.nix   |  48 +++
 .../vendor/2_26/src/libflake-c/package.nix    |  48 +++
 .../2_26/src/libflake-tests/package.nix       |  79 ++++
 .../nix/vendor/2_26/src/libflake/package.nix  |  47 +++
 .../nix/vendor/2_26/src/libmain-c/package.nix |  50 +++
 .../nix/vendor/2_26/src/libmain/package.nix   |  44 ++
 .../vendor/2_26/src/libstore-c/package.nix    |  46 +++
 .../src/libstore-test-support/package.nix     |  50 +++
 .../2_26/src/libstore-tests/package.nix       |  95 +++++
 .../nix/vendor/2_26/src/libstore/package.nix  |  92 +++++
 .../nix/vendor/2_26/src/libutil-c/package.nix |  44 ++
 .../2_26/src/libutil-test-support/package.nix |  48 +++
 .../vendor/2_26/src/libutil-tests/package.nix |  78 ++++
 .../nix/vendor/2_26/src/libutil/package.nix   |  70 ++++
 .../nix/vendor/2_26/src/nix/package.nix       | 102 +++++
 .../nix/vendor/2_26/src/perl/package.nix      |  82 ++++
 .../vendor/2_26/tests/functional/package.nix  | 105 +++++
 64 files changed, 2476 insertions(+), 2476 deletions(-)
 delete mode 100644 pkgs/tools/package-management/nix/2_26/.version
 delete mode 100644 pkgs/tools/package-management/nix/2_26/componentized.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/dependencies.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/doc/manual/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/packaging/components.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/packaging/everything.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/source.json
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/external-api-docs/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/internal-api-docs/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libcmd/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libexpr-c/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libexpr-test-support/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libexpr-tests/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libexpr/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libfetchers-tests/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libfetchers/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libflake-c/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libflake-tests/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libflake/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libmain-c/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libmain/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libstore-c/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libstore-test-support/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libstore-tests/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libstore/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libutil-c/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libutil-test-support/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libutil-tests/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/libutil/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/nix/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/src/perl/package.nix
 delete mode 100644 pkgs/tools/package-management/nix/2_26/tests/functional/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/.version
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/dependencies.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/doc/manual/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/source.json
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/external-api-docs/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/internal-api-docs/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libcmd/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-c/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-test-support/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-tests/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libexpr/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libfetchers-tests/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libfetchers/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libflake-c/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libflake-tests/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libflake/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libmain-c/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libmain/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libstore-c/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libstore-test-support/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libstore-tests/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libstore/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libutil-c/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libutil-test-support/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libutil-tests/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/libutil/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/nix/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/src/perl/package.nix
 create mode 100644 pkgs/tools/package-management/nix/vendor/2_26/tests/functional/package.nix

diff --git a/pkgs/tools/package-management/nix/2_26/.version b/pkgs/tools/package-management/nix/2_26/.version
deleted file mode 100644
index 53effa101a05..000000000000
--- a/pkgs/tools/package-management/nix/2_26/.version
+++ /dev/null
@@ -1 +0,0 @@
-2.26.1
\ No newline at end of file
diff --git a/pkgs/tools/package-management/nix/2_26/componentized.nix b/pkgs/tools/package-management/nix/2_26/componentized.nix
deleted file mode 100644
index 6889ff1edad0..000000000000
--- a/pkgs/tools/package-management/nix/2_26/componentized.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  splicePackages,
-  generateSplicesForMkScope,
-  newScope,
-  pkgs,
-  stdenv,
-  libgit2-thin-packfile,
-  ...
-}:
-let
-  officialRelease = true;
-  src = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./source.json));
-
-  # A new scope, so that we can use `callPackage` to inject our own interdependencies
-  # without "polluting" the top level "`pkgs`" attrset.
-  # This also has the benefit of providing us with a distinct set of packages
-  # we can iterate over.
-  nixComponents =
-    lib.makeScopeWithSplicing'
-      {
-        inherit splicePackages;
-        inherit (nixDependencies) newScope;
-      }
-      {
-        otherSplices = generateSplicesForMkScope "nixComponents";
-        f = import ./packaging/components.nix {
-          inherit
-            lib
-            officialRelease
-            pkgs
-            src
-            stdenv
-            ;
-        };
-      };
-
-  # The dependencies are in their own scope, so that they don't have to be
-  # in Nixpkgs top level `pkgs` or `nixComponents`.
-  nixDependencies =
-    lib.makeScopeWithSplicing'
-      {
-        inherit splicePackages;
-        inherit newScope; # layered directly on pkgs, unlike nixComponents above
-      }
-      {
-        otherSplices = generateSplicesForMkScope "nixDependencies";
-        f = import ./dependencies.nix {
-          inherit pkgs;
-          inherit stdenv;
-          inherit libgit2-thin-packfile;
-        };
-      };
-in
-(nixComponents.overrideSource src).nix-everything
diff --git a/pkgs/tools/package-management/nix/2_26/dependencies.nix b/pkgs/tools/package-management/nix/2_26/dependencies.nix
deleted file mode 100644
index ca8d928cad56..000000000000
--- a/pkgs/tools/package-management/nix/2_26/dependencies.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-# These overrides are applied to the dependencies of the Nix components.
-
-{
-  # The raw Nixpkgs, not affected by this scope
-  pkgs,
-
-  stdenv,
-  libgit2-thin-packfile,
-}:
-
-let
-  prevStdenv = stdenv;
-in
-
-let
-  stdenv = if prevStdenv.isDarwin && prevStdenv.isx86_64 then darwinStdenv else prevStdenv;
-
-  # Fix the following error with the default x86_64-darwin SDK:
-  #
-  #     error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
-  #
-  # Despite the use of the 10.13 deployment target here, the aligned
-  # allocation function Clang uses with this setting actually works
-  # all the way back to 10.6.
-  darwinStdenv = pkgs.overrideSDK prevStdenv { darwinMinVersion = "10.13"; };
-in
-scope: {
-  inherit stdenv;
-  inherit libgit2-thin-packfile;
-
-  aws-sdk-cpp =
-    (pkgs.aws-sdk-cpp.override {
-      apis = [
-        "s3"
-        "transfer"
-      ];
-      customMemoryManagement = false;
-    }).overrideAttrs
-      {
-        # only a stripped down version is built, which takes a lot less resources
-        # to build, so we don't need a "big-parallel" machine.
-        requiredSystemFeatures = [ ];
-      };
-
-  boehmgc = pkgs.boehmgc.override {
-    enableLargeConfig = true;
-  };
-
-  libgit2 = libgit2-thin-packfile;
-}
diff --git a/pkgs/tools/package-management/nix/2_26/doc/manual/package.nix b/pkgs/tools/package-management/nix/2_26/doc/manual/package.nix
deleted file mode 100644
index 8f5d0dfe1370..000000000000
--- a/pkgs/tools/package-management/nix/2_26/doc/manual/package.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  mkMesonDerivation,
-
-  meson,
-  ninja,
-  lowdown-unsandboxed,
-  mdbook,
-  mdbook-linkcheck,
-  jq,
-  python3,
-  rsync,
-  nix-cli,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonDerivation (finalAttrs: {
-  pname = "nix-manual";
-  inherit version;
-
-  workDir = ./.;
-  fileset =
-    fileset.difference
-      (fileset.unions [
-        ../../.version
-        # Too many different types of files to filter for now
-        ../../doc/manual
-        ./.
-      ])
-      # Do a blacklist instead
-      ../../doc/manual/package.nix;
-
-  # TODO the man pages should probably be separate
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  # Hack for sake of the dev shell
-  passthru.externalNativeBuildInputs = [
-    meson
-    ninja
-    (lib.getBin lowdown-unsandboxed)
-    mdbook
-    mdbook-linkcheck
-    jq
-    python3
-    rsync
-  ];
-
-  nativeBuildInputs = finalAttrs.passthru.externalNativeBuildInputs ++ [
-    nix-cli
-  ];
-
-  preConfigure = ''
-    chmod u+w ./.version
-    echo ${finalAttrs.version} > ./.version
-  '';
-
-  postInstall = ''
-    mkdir -p ''$out/nix-support
-    echo "doc manual ''$out/share/doc/nix/manual" >> ''$out/nix-support/hydra-build-products
-  '';
-
-  meta = {
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/tools/package-management/nix/2_26/packaging/components.nix b/pkgs/tools/package-management/nix/2_26/packaging/components.nix
deleted file mode 100644
index b964bd3f28e6..000000000000
--- a/pkgs/tools/package-management/nix/2_26/packaging/components.nix
+++ /dev/null
@@ -1,389 +0,0 @@
-{
-  lib,
-  pkgs,
-  src,
-  stdenv,
-  officialRelease,
-}:
-
-scope:
-
-let
-  inherit (scope)
-    callPackage
-    ;
-  inherit (pkgs.buildPackages)
-    meson
-    ninja
-    pkg-config
-    ;
-
-  baseVersion = lib.fileContents ../.version;
-
-  versionSuffix = lib.optionalString (!officialRelease) "pre";
-
-  fineVersionSuffix =
-    lib.optionalString (!officialRelease)
-      "pre${
-        builtins.substring 0 8 (src.lastModifiedDate or src.lastModified or "19700101")
-      }_${src.shortRev or "dirty"}";
-
-  fineVersion = baseVersion + fineVersionSuffix;
-
-  root = ../.;
-
-  # Indirection for Nixpkgs to override when package.nix files are vendored
-  filesetToSource = lib.fileset.toSource;
-
-  /**
-    Given a set of layers, create a mkDerivation-like function
-  */
-  mkPackageBuilder =
-    exts: userFn: stdenv.mkDerivation (lib.extends (lib.composeManyExtensions exts) userFn);
-
-  setVersionLayer = finalAttrs: prevAttrs: {
-    preConfigure =
-      prevAttrs.prevAttrs or ""
-      +
-        # Update the repo-global .version file.
-        # Symlink ./.version points there, but by default only workDir is writable.
-        ''
-          chmod u+w ./.version
-          echo ${finalAttrs.version} > ./.version
-        '';
-  };
-
-  localSourceLayer =
-    finalAttrs: prevAttrs:
-    let
-      workDirPath =
-        # Ideally we'd pick finalAttrs.workDir, but for now `mkDerivation` has
-        # the requirement that everything except passthru and meta must be
-        # serialized by mkDerivation, which doesn't work for this.
-        prevAttrs.workDir;
-
-      workDirSubpath = lib.path.removePrefix root workDirPath;
-      sources =
-        assert prevAttrs.fileset._type == "fileset";
-        prevAttrs.fileset;
-      src = lib.fileset.toSource {
-        fileset = sources;
-        inherit root;
-      };
-
-    in
-    {
-      sourceRoot = "${src.name}/" + workDirSubpath;
-      inherit src;
-
-      # Clear what `derivation` can't/shouldn't serialize; see prevAttrs.workDir.
-      fileset = null;
-      workDir = null;
-    };
-
-  resolveRelPath = p: lib.path.removePrefix root p;
-
-  makeFetchedSourceLayer =
-    finalScope: finalAttrs: prevAttrs:
-    let
-      workDirPath =
-        # Ideally we'd pick finalAttrs.workDir, but for now `mkDerivation` has
-        # the requirement that everything except passthru and meta must be
-        # serialized by mkDerivation, which doesn't work for this.
-        prevAttrs.workDir;
-
-      workDirSubpath = resolveRelPath workDirPath;
-
-    in
-    {
-      sourceRoot = "${finalScope.patchedSrc.name}/" + workDirSubpath;
-      src = finalScope.patchedSrc;
-      version =
-        let
-          n = lib.length finalScope.patches;
-        in
-        if n == 0 then prevAttrs.version else prevAttrs.version + "+${toString n}";
-
-      # Clear what `derivation` can't/shouldn't serialize; see prevAttrs.workDir.
-      fileset = null;
-      workDir = null;
-    };
-
-  mesonLayer = finalAttrs: prevAttrs: {
-    # NOTE:
-    # As of https://github.com/NixOS/nixpkgs/blob/8baf8241cea0c7b30e0b8ae73474cb3de83c1a30/pkgs/by-name/me/meson/setup-hook.sh#L26,
-    # `mesonBuildType` defaults to `plain` if not specified. We want our Nix-built binaries to be optimized by default.
-    # More on build types here: https://mesonbuild.com/Builtin-options.html#details-for-buildtype.
-    mesonBuildType = "release";
-    # NOTE:
-    # Users who are debugging Nix builds are expected to set the environment variable `mesonBuildType`, per the
-    # guidance in https://github.com/NixOS/nix/blob/8a3fc27f1b63a08ac983ee46435a56cf49ebaf4a/doc/manual/source/development/debugging.md?plain=1#L10.
-    # For this reason, we don't want to refer to `finalAttrs.mesonBuildType` here, but rather use the environment variable.
-    preConfigure =
-      prevAttrs.preConfigure or ""
-      +
-        lib.optionalString
-          (
-            !stdenv.hostPlatform.isWindows
-            # build failure
-            && !stdenv.hostPlatform.isStatic
-            # LTO breaks exception handling on x86-64-darwin.
-            && stdenv.system != "x86_64-darwin"
-          )
-          ''
-            case "$mesonBuildType" in
-            release|minsize) appendToVar mesonFlags "-Db_lto=true"  ;;
-            *)               appendToVar mesonFlags "-Db_lto=false" ;;
-            esac
-          '';
-    nativeBuildInputs = [
-      meson
-      ninja
-    ] ++ prevAttrs.nativeBuildInputs or [ ];
-    mesonCheckFlags = prevAttrs.mesonCheckFlags or [ ] ++ [
-      "--print-errorlogs"
-    ];
-  };
-
-  mesonBuildLayer = finalAttrs: prevAttrs: {
-    nativeBuildInputs = prevAttrs.nativeBuildInputs or [ ] ++ [
-      pkg-config
-    ];
-    separateDebugInfo = !stdenv.hostPlatform.isStatic;
-    hardeningDisable = lib.optional stdenv.hostPlatform.isStatic "pie";
-    env =
-      prevAttrs.env or { }
-      // lib.optionalAttrs (
-        stdenv.isLinux
-        && !(stdenv.hostPlatform.isStatic && stdenv.system == "aarch64-linux")
-        && !(stdenv.hostPlatform.useLLVM or false)
-      ) { LDFLAGS = "-fuse-ld=gold"; };
-  };
-
-  mesonLibraryLayer = finalAttrs: prevAttrs: {
-    outputs = prevAttrs.outputs or [ "out" ] ++ [ "dev" ];
-  };
-
-  # Work around weird `--as-needed` linker behavior with BSD, see
-  # https://github.com/mesonbuild/meson/issues/3593
-  bsdNoLinkAsNeeded =
-    finalAttrs: prevAttrs:
-    lib.optionalAttrs stdenv.hostPlatform.isBSD {
-      mesonFlags = [ (lib.mesonBool "b_asneeded" false) ] ++ prevAttrs.mesonFlags or [ ];
-    };
-
-  nixDefaultsLayer = finalAttrs: prevAttrs: {
-    strictDeps = prevAttrs.strictDeps or true;
-    enableParallelBuilding = true;
-    pos = builtins.unsafeGetAttrPos "pname" prevAttrs;
-    meta = prevAttrs.meta or { } // {
-      homepage = prevAttrs.meta.homepage or "https://nixos.org/nix";
-      longDescription =
-        prevAttrs.longDescription or ''
-          Nix is a powerful package manager for mainly Linux and other Unix systems that
-          makes package management reliable and reproducible. It provides atomic
-          upgrades and rollbacks, side-by-side installation of multiple versions of
-          a package, multi-user package management and easy setup of build
-          environments.
-        '';
-      license = prevAttrs.meta.license or lib.licenses.lgpl21Plus;
-      maintainers = prevAttrs.meta.maintainers or [ ] ++ lib.teams.nix.members;
-      platforms = prevAttrs.meta.platforms or (lib.platforms.unix ++ lib.platforms.windows);
-    };
-  };
-
-  /**
-    Append patches to the source layer.
-  */
-  appendPatches =
-    scope: patches:
-    scope.overrideScope (
-      finalScope: prevScope: {
-        patches = prevScope.patches ++ patches;
-      }
-    );
-
-in
-
-# This becomes the pkgs.nixComponents attribute set
-{
-  version = baseVersion + versionSuffix;
-  inherit versionSuffix;
-  maintainers = lib.teams.nix.members;
-
-  inherit filesetToSource;
-
-  /**
-    A user-provided extension function to apply to each component derivation.
-  */
-  mesonComponentOverrides = finalAttrs: prevAttrs: { };
-
-  /**
-    An overridable derivation layer for handling the sources.
-  */
-  sourceLayer = localSourceLayer;
-
-  /**
-    Resolve a path value to either itself or a path in the `src`, depending
-    whether `overrideSource` was called.
-  */
-  resolvePath = p: p;
-
-  /**
-    Apply an extension function (i.e. overlay-shaped) to all component derivations.
-  */
-  overrideAllMesonComponents =
-    f:
-    scope.overrideScope (
-      finalScope: prevScope: {
-        mesonComponentOverrides = lib.composeExtensions scope.mesonComponentOverrides f;
-      }
-    );
-
-  /**
-    Provide an alternate source. This allows the expressions to be vendored without copying the sources,
-    but it does make the build non-granular; all components will use a complete source.
-
-    Packaging expressions will be ignored.
-  */
-  overrideSource =
-    src:
-    scope.overrideScope (
-      finalScope: prevScope: {
-        sourceLayer = makeFetchedSourceLayer finalScope;
-        /**
-          Unpatched source for the build of Nix. Packaging expressions will be ignored.
-        */
-        src = src;
-        /**
-          Patches for the whole Nix source. Changes to packaging expressions will be ignored.
-        */
-        patches = [ ];
-        /**
-          Fetched and patched source to be used in component derivations.
-        */
-        patchedSrc =
-          if finalScope.patches == [ ] then
-            src
-          else
-            pkgs.buildPackages.srcOnly (
-              pkgs.buildPackages.stdenvNoCC.mkDerivation {
-                name = "${finalScope.src.name or "nix-source"}-patched";
-                inherit (finalScope) src patches;
-              }
-            );
-
-        resolvePath = p: finalScope.patchedSrc + "/${resolveRelPath p}";
-        filesetToSource = { root, fileset }: finalScope.resolvePath root;
-
-        appendPatches = appendPatches finalScope;
-      }
-    );
-
-  /**
-    Append patches to be applied to the whole Nix source.
-    This affects all components.
-
-    Changes to the packaging expressions will be ignored.
-  */
-  appendPatches =
-    patches:
-    # switch to "fetched" source first, so that patches apply to the whole tree.
-    (scope.overrideSource "${./..}").appendPatches patches;
-
-  mkMesonDerivation = mkPackageBuilder [
-    nixDefaultsLayer
-    scope.sourceLayer
-    setVersionLayer
-    mesonLayer
-    scope.mesonComponentOverrides
-  ];
-  mkMesonExecutable = mkPackageBuilder [
-    nixDefaultsLayer
-    bsdNoLinkAsNeeded
-    scope.sourceLayer
-    setVersionLayer
-    mesonLayer
-    mesonBuildLayer
-    scope.mesonComponentOverrides
-  ];
-  mkMesonLibrary = mkPackageBuilder [
-    nixDefaultsLayer
-    bsdNoLinkAsNeeded
-    scope.sourceLayer
-    mesonLayer
-    setVersionLayer
-    mesonBuildLayer
-    mesonLibraryLayer
-    scope.mesonComponentOverrides
-  ];
-
-  nix-util = callPackage ../src/libutil/package.nix { };
-  nix-util-c = callPackage ../src/libutil-c/package.nix { };
-  nix-util-test-support = callPackage ../src/libutil-test-support/package.nix { };
-  nix-util-tests = callPackage ../src/libutil-tests/package.nix { };
-
-  nix-store = callPackage ../src/libstore/package.nix { };
-  nix-store-c = callPackage ../src/libstore-c/package.nix { };
-  nix-store-test-support = callPackage ../src/libstore-test-support/package.nix { };
-  nix-store-tests = callPackage ../src/libstore-tests/package.nix { };
-
-  nix-fetchers = callPackage ../src/libfetchers/package.nix { };
-  nix-fetchers-tests = callPackage ../src/libfetchers-tests/package.nix { };
-
-  nix-expr = callPackage ../src/libexpr/package.nix { };
-  nix-expr-c = callPackage ../src/libexpr-c/package.nix { };
-  nix-expr-test-support = callPackage ../src/libexpr-test-support/package.nix { };
-  nix-expr-tests = callPackage ../src/libexpr-tests/package.nix { };
-
-  nix-flake = callPackage ../src/libflake/package.nix { };
-  nix-flake-c = callPackage ../src/libflake-c/package.nix { };
-  nix-flake-tests = callPackage ../src/libflake-tests/package.nix { };
-
-  nix-main = callPackage ../src/libmain/package.nix { };
-  nix-main-c = callPackage ../src/libmain-c/package.nix { };
-
-  nix-cmd = callPackage ../src/libcmd/package.nix { };
-
-  nix-cli = callPackage ../src/nix/package.nix { version = fineVersion; };
-
-  nix-functional-tests = callPackage ../tests/functional/package.nix {
-    version = fineVersion;
-  };
-
-  nix-manual = callPackage ../doc/manual/package.nix { version = fineVersion; };
-  nix-internal-api-docs = callPackage ../src/internal-api-docs/package.nix { version = fineVersion; };
-  nix-external-api-docs = callPackage ../src/external-api-docs/package.nix { version = fineVersion; };
-
-  nix-perl-bindings = callPackage ../src/perl/package.nix { };
-
-  nix-everything = callPackage ../packaging/everything.nix { } // {
-    # Note: no `passthru.overrideAllMesonComponents`
-    #       This would propagate into `nix.overrideAttrs f`, but then discard
-    #       `f` when `.overrideAllMesonComponents` is used.
-    #       Both "methods" should be views on the same fixpoint overriding mechanism
-    #       for that to work. For now, we intentionally don't support the broken
-    #       two-fixpoint solution.
-    /**
-      Apply an extension function (i.e. overlay-shaped) to all component derivations, and return the nix package.
-    */
-    overrideAllMesonComponents = f: (scope.overrideAllMesonComponents f).nix-everything;
-
-    /**
-      Append patches to be applied to the whole Nix source.
-      This affects all components.
-
-      Changes to the packaging expressions will be ignored.
-    */
-    appendPatches = ps: (scope.appendPatches ps).nix-everything;
-
-    /**
-      Provide an alternate source. This allows the expressions to be vendored without copying the sources,
-      but it does make the build non-granular; all components will use a complete source.
-
-      Packaging expressions will be ignored.
-    */
-    overrideSource = src: (scope.overrideSource src).nix-everything;
-
-  };
-}
diff --git a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
deleted file mode 100644
index 0ff50ab5862c..000000000000
--- a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
+++ /dev/null
@@ -1,242 +0,0 @@
-{
-  lib,
-  stdenv,
-  lndir,
-  buildEnv,
-
-  nix-util,
-  nix-util-c,
-  nix-util-tests,
-
-  nix-store,
-  nix-store-c,
-  nix-store-tests,
-
-  nix-fetchers,
-  nix-fetchers-tests,
-
-  nix-expr,
-  nix-expr-c,
-  nix-expr-tests,
-
-  nix-flake,
-  nix-flake-c,
-  nix-flake-tests,
-
-  nix-main,
-  nix-main-c,
-
-  nix-cmd,
-
-  nix-cli,
-
-  nix-functional-tests,
-
-  nix-manual,
-  nix-internal-api-docs,
-  nix-external-api-docs,
-
-  nix-perl-bindings,
-
-  testers,
-
-  patchedSrc ? null,
-}:
-
-let
-  libs =
-    {
-      inherit
-        nix-util
-        nix-util-c
-        nix-store
-        nix-store-c
-        nix-fetchers
-        nix-expr
-        nix-expr-c
-        nix-flake
-        nix-flake-c
-        nix-main
-        nix-main-c
-        nix-cmd
-        ;
-    }
-    // lib.optionalAttrs
-      (!stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
-      {
-        # Currently fails in static build
-        inherit
-          nix-perl-bindings
-          ;
-      };
-
-  devdoc = buildEnv {
-    name = "nix-${nix-cli.version}-devdoc";
-    paths = [
-      nix-internal-api-docs
-      nix-external-api-docs
-    ];
-  };
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nix";
-  version = nix-cli.version;
-
-  /**
-    This package uses a multi-output derivation, even though some outputs could
-    have been provided directly by the constituent component that provides it.
-
-    This is because not all tooling handles packages composed of arbitrary
-    outputs yet. This includes nix itself, https://github.com/NixOS/nix/issues/6507.
-
-    `devdoc` is also available, but not listed here, because this attribute is
-    not an output of the same derivation that provides `out`, `dev`, etc.
-  */
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-    "man"
-  ];
-
-  /**
-    Unpacking is handled in this package's constituent components
-  */
-  dontUnpack = true;
-  /**
-    Building is handled in this package's constituent components
-  */
-  dontBuild = true;
-
-  /**
-    `doCheck` controles whether tests are added as build gate for the combined package.
-    This includes both the unit tests and the functional tests, but not the
-    integration tests that run in CI (the flake's `hydraJobs` and some of the `checks`).
-  */
-  doCheck = true;
-
-  /**
-    `fixupPhase` currently doesn't understand that a symlink output isn't writable.
-
-    We don't compile or link anything in this derivation, so fixups aren't needed.
-  */
-  dontFixup = true;
-
-  checkInputs =
-    [
-      # Make sure the unit tests have passed
-      nix-util-tests.tests.run
-      nix-store-tests.tests.run
-      nix-expr-tests.tests.run
-      nix-fetchers-tests.tests.run
-      nix-flake-tests.tests.run
-
-      # Make sure the functional tests have passed
-      nix-functional-tests
-    ]
-    ++ lib.optionals
-      (!stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
-      [
-        # Perl currently fails in static build
-        # TODO: Split out tests into a separate derivation?
-        nix-perl-bindings
-      ];
-
-  nativeBuildInputs = [
-    lndir
-  ];
-
-  installPhase =
-    let
-      devPaths = lib.mapAttrsToList (_k: lib.getDev) finalAttrs.finalPackage.libs;
-    in
-    ''
-      mkdir -p $out $dev/nix-support $doc $man
-
-      # Custom files
-      echo $libs >> $dev/nix-support/propagated-build-inputs
-      echo ${nix-cli} ${lib.escapeShellArgs devPaths} >> $dev/nix-support/propagated-build-inputs
-
-      # Merged outputs
-      lndir ${nix-cli} $out
-
-      for lib in ${lib.escapeShellArgs devPaths}; do
-        lndir $lib $dev
-      done
-
-      # Forwarded outputs
-      ln -s ${nix-manual} $doc
-      ln -s ${nix-manual.man} $man
-    '';
-
-  passthru = {
-    inherit (nix-cli) version;
-    src = patchedSrc;
-
-    /**
-      These are the libraries that are part of the Nix project. They are used
-      by the Nix CLI and other tools.
-
-      If you need to use these libraries in your project, we recommend to use
-      the `-c` C API libraries exclusively, if possible.
-
-      We also recommend that you build the complete package to ensure that the unit tests pass.
-      You could do this in CI, or by passing it in an unused environment variable. e.g in a `mkDerivation` call:
-
-      ```nix
-        buildInputs = [ nix.libs.nix-util-c nix.libs.nix-store-c ];
-        # Make sure the nix libs we use are ok
-        unusedInputsForTests = [ nix ];
-        disallowedReferences = nix.all;
-      ```
-    */
-    inherit libs;
-
-    /**
-      Developer documentation for `nix`, in `share/doc/nix/{internal,external}-api/`.
-
-      This is not a proper output; see `outputs` for context.
-    */
-    inherit devdoc;
-
-    /**
-      Extra tests that test this package, but do not run as part of the build.
-      See <https://nixos.org/manual/nixpkgs/stable/index.html#var-passthru-tests>
-    */
-    tests = {
-      pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
-      };
-    };
-  };
-
-  meta = {
-    mainProgram = "nix";
-    description = "The Nix package manager";
-    longDescription = nix-cli.meta.longDescription;
-    homepage = nix-cli.meta.homepage;
-    license = nix-cli.meta.license;
-    maintainers = lib.teams.nix.members;
-    platforms = nix-cli.meta.platforms;
-    outputsToInstall = [
-      "out"
-      "man"
-    ];
-    pkgConfigModules = [
-      "nix-cmd"
-      "nix-expr"
-      "nix-expr-c"
-      "nix-fetchers"
-      "nix-flake"
-      "nix-flake-c"
-      "nix-main"
-      "nix-main-c"
-      "nix-store"
-      "nix-store-c"
-      "nix-util"
-      "nix-util-c"
-    ];
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/source.json b/pkgs/tools/package-management/nix/2_26/source.json
deleted file mode 100644
index 09afd9c0640f..000000000000
--- a/pkgs/tools/package-management/nix/2_26/source.json
+++ /dev/null
@@ -1,6 +0,0 @@
-{
-    "owner": "NixOS",
-    "repo": "nix",
-    "rev": "36bd92736faaf81c6af3dff8f560963eb4e76b14",
-    "hash": "sha256-1T7WRNfUMsiiNB77BuHElzjavguL8oJx+wBtfMcobq8="
-}
diff --git a/pkgs/tools/package-management/nix/2_26/src/external-api-docs/package.nix b/pkgs/tools/package-management/nix/2_26/src/external-api-docs/package.nix
deleted file mode 100644
index b194e16d4608..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/external-api-docs/package.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  mkMesonDerivation,
-
-  doxygen,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonDerivation (finalAttrs: {
-  pname = "nix-external-api-docs";
-  inherit version;
-
-  workDir = ./.;
-  fileset =
-    let
-      cpp = fileset.fileFilter (file: file.hasExt "cc" || file.hasExt "h");
-    in
-    fileset.unions [
-      ./.version
-      ../../.version
-      ./meson.build
-      ./doxygen.cfg.in
-      ./README.md
-      # Source is not compiled, but still must be available for Doxygen
-      # to gather comments.
-      (cpp ../libexpr-c)
-      (cpp ../libflake-c)
-      (cpp ../libstore-c)
-      (cpp ../libutil-c)
-    ];
-
-  nativeBuildInputs = [
-    doxygen
-  ];
-
-  preConfigure = ''
-    chmod u+w ./.version
-    echo ${finalAttrs.version} > ./.version
-  '';
-
-  postInstall = ''
-    mkdir -p ''${!outputDoc}/nix-support
-    echo "doc external-api-docs $out/share/doc/nix/external-api/html" >> ''${!outputDoc}/nix-support/hydra-build-products
-  '';
-
-  meta = {
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/internal-api-docs/package.nix b/pkgs/tools/package-management/nix/2_26/src/internal-api-docs/package.nix
deleted file mode 100644
index 6c4f354aee5c..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/internal-api-docs/package.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  mkMesonDerivation,
-
-  doxygen,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonDerivation (finalAttrs: {
-  pname = "nix-internal-api-docs";
-  inherit version;
-
-  workDir = ./.;
-  fileset =
-    let
-      cpp = fileset.fileFilter (file: file.hasExt "cc" || file.hasExt "hh");
-    in
-    fileset.unions [
-      ./.version
-      ../../.version
-      ./meson.build
-      ./doxygen.cfg.in
-      # Source is not compiled, but still must be available for Doxygen
-      # to gather comments.
-      (cpp ../.)
-    ];
-
-  nativeBuildInputs = [
-    doxygen
-  ];
-
-  preConfigure = ''
-    chmod u+w ./.version
-    echo ${finalAttrs.version} > ./.version
-  '';
-
-  postInstall = ''
-    mkdir -p ''${!outputDoc}/nix-support
-    echo "doc internal-api-docs $out/share/doc/nix/internal-api/html" >> ''${!outputDoc}/nix-support/hydra-build-products
-  '';
-
-  meta = {
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libcmd/package.nix b/pkgs/tools/package-management/nix/2_26/src/libcmd/package.nix
deleted file mode 100644
index d459d1c20fb5..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libcmd/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkMesonLibrary,
-
-  nix-util,
-  nix-store,
-  nix-fetchers,
-  nix-expr,
-  nix-flake,
-  nix-main,
-  editline,
-  readline,
-  lowdown,
-  nlohmann_json,
-
-  # Configuration Options
-
-  version,
-
-  # Whether to enable Markdown rendering in the Nix binary.
-  enableMarkdown ? !stdenv.hostPlatform.isWindows,
-
-  # Which interactive line editor library to use for Nix's repl.
-  #
-  # Currently supported choices are:
-  #
-  # - editline (default)
-  # - readline
-  readlineFlavor ? if stdenv.hostPlatform.isWindows then "readline" else "editline",
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-cmd";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  buildInputs = [
-    ({ inherit editline readline; }.${readlineFlavor})
-  ] ++ lib.optional enableMarkdown lowdown;
-
-  propagatedBuildInputs = [
-    nix-util
-    nix-store
-    nix-fetchers
-    nix-expr
-    nix-flake
-    nix-main
-    nlohmann_json
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "markdown" enableMarkdown)
-    (lib.mesonOption "readline-flavor" readlineFlavor)
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libexpr-c/package.nix b/pkgs/tools/package-management/nix/2_26/src/libexpr-c/package.nix
deleted file mode 100644
index 694fbc1fe789..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libexpr-c/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-store-c,
-  nix-expr,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-expr-c";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-    (fileset.fileFilter (file: file.hasExt "h") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-store-c
-    nix-expr
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libexpr-test-support/package.nix b/pkgs/tools/package-management/nix/2_26/src/libexpr-test-support/package.nix
deleted file mode 100644
index 44b0ff386313..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libexpr-test-support/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-store-test-support,
-  nix-expr,
-  nix-expr-c,
-
-  rapidcheck,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-util-test-support";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-store-test-support
-    nix-expr
-    nix-expr-c
-    rapidcheck
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libexpr-tests/package.nix b/pkgs/tools/package-management/nix/2_26/src/libexpr-tests/package.nix
deleted file mode 100644
index 51d52e935bf5..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libexpr-tests/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  buildPackages,
-  stdenv,
-  mkMesonExecutable,
-
-  nix-expr,
-  nix-expr-c,
-  nix-expr-test-support,
-
-  rapidcheck,
-  gtest,
-  runCommand,
-
-  # Configuration Options
-
-  version,
-  resolvePath,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonExecutable (finalAttrs: {
-  pname = "nix-expr-tests";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  buildInputs = [
-    nix-expr
-    nix-expr-c
-    nix-expr-test-support
-    rapidcheck
-    gtest
-  ];
-
-  mesonFlags = [
-  ];
-
-  passthru = {
-    tests = {
-      run =
-        runCommand "${finalAttrs.pname}-run"
-          {
-            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
-          }
-          (
-            lib.optionalString stdenv.hostPlatform.isWindows ''
-              export HOME="$PWD/home-dir"
-              mkdir -p "$HOME"
-            ''
-            + ''
-              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
-              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
-              touch $out
-            ''
-          );
-    };
-  };
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libexpr/package.nix b/pkgs/tools/package-management/nix/2_26/src/libexpr/package.nix
deleted file mode 100644
index 533dae9f253c..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libexpr/package.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkMesonLibrary,
-
-  bison,
-  flex,
-  cmake, # for resolving toml11 dep
-
-  nix-util,
-  nix-store,
-  nix-fetchers,
-  boost,
-  boehmgc,
-  nlohmann_json,
-  toml11,
-
-  # Configuration Options
-
-  version,
-
-  # Whether to use garbage collection for the Nix language evaluator.
-  #
-  # If it is disabled, we just leak memory, but this is not as bad as it
-  # sounds so long as evaluation just takes places within short-lived
-  # processes. (When the process exits, the memory is reclaimed; it is
-  # only leaked *within* the process.)
-  #
-  # Temporarily disabled on Windows because the `GC_throw_bad_alloc`
-  # symbol is missing during linking.
-  enableGC ? !stdenv.hostPlatform.isWindows,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-expr";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    ./meson.options
-    ./primops/meson.build
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-    ./lexer.l
-    ./parser.y
-    (fileset.difference (fileset.fileFilter (file: file.hasExt "nix") ./.) ./package.nix)
-  ];
-
-  nativeBuildInputs = [
-    bison
-    flex
-    cmake
-  ];
-
-  buildInputs = [
-    toml11
-  ];
-
-  propagatedBuildInputs = [
-    nix-util
-    nix-store
-    nix-fetchers
-  ] ++ finalAttrs.passthru.externalPropagatedBuildInputs;
-
-  # Hack for sake of the dev shell
-  passthru.externalPropagatedBuildInputs = [
-    boost
-    nlohmann_json
-  ] ++ lib.optional enableGC boehmgc;
-
-  mesonFlags = [
-    (lib.mesonEnable "gc" enableGC)
-  ];
-
-  env = {
-    # Needed for Meson to find Boost.
-    # https://github.com/NixOS/nixpkgs/issues/86131.
-    BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
-    BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
-  };
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libfetchers-tests/package.nix b/pkgs/tools/package-management/nix/2_26/src/libfetchers-tests/package.nix
deleted file mode 100644
index 1e379fc5ade2..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libfetchers-tests/package.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  buildPackages,
-  stdenv,
-  mkMesonExecutable,
-
-  nix-fetchers,
-  nix-store-test-support,
-
-  rapidcheck,
-  gtest,
-  runCommand,
-
-  # Configuration Options
-
-  version,
-  resolvePath,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonExecutable (finalAttrs: {
-  pname = "nix-fetchers-tests";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  buildInputs = [
-    nix-fetchers
-    nix-store-test-support
-    rapidcheck
-    gtest
-  ];
-
-  mesonFlags = [
-  ];
-
-  passthru = {
-    tests = {
-      run =
-        runCommand "${finalAttrs.pname}-run"
-          {
-            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
-          }
-          (
-            lib.optionalString stdenv.hostPlatform.isWindows ''
-              export HOME="$PWD/home-dir"
-              mkdir -p "$HOME"
-            ''
-            + ''
-              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
-              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
-              touch $out
-            ''
-          );
-    };
-  };
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libfetchers/package.nix b/pkgs/tools/package-management/nix/2_26/src/libfetchers/package.nix
deleted file mode 100644
index 3f52e987800e..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libfetchers/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-util,
-  nix-store,
-  nlohmann_json,
-  libgit2,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-fetchers";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  buildInputs = [
-    libgit2
-  ];
-
-  propagatedBuildInputs = [
-    nix-store
-    nix-util
-    nlohmann_json
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libflake-c/package.nix b/pkgs/tools/package-management/nix/2_26/src/libflake-c/package.nix
deleted file mode 100644
index 1149508523e9..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libflake-c/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-store-c,
-  nix-expr-c,
-  nix-flake,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-flake-c";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-    (fileset.fileFilter (file: file.hasExt "h") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-expr-c
-    nix-store-c
-    nix-flake
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libflake-tests/package.nix b/pkgs/tools/package-management/nix/2_26/src/libflake-tests/package.nix
deleted file mode 100644
index 714f3791ad90..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libflake-tests/package.nix
+++ /dev/null
@@ -1,79 +0,0 @@
-{
-  lib,
-  buildPackages,
-  stdenv,
-  mkMesonExecutable,
-
-  nix-flake,
-  nix-flake-c,
-  nix-expr-test-support,
-
-  rapidcheck,
-  gtest,
-  runCommand,
-
-  # Configuration Options
-
-  version,
-  resolvePath,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonExecutable (finalAttrs: {
-  pname = "nix-flake-tests";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  buildInputs = [
-    nix-flake
-    nix-flake-c
-    nix-expr-test-support
-    rapidcheck
-    gtest
-  ];
-
-  mesonFlags = [
-  ];
-
-  passthru = {
-    tests = {
-      run =
-        runCommand "${finalAttrs.pname}-run"
-          {
-            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
-          }
-          (
-            lib.optionalString stdenv.hostPlatform.isWindows ''
-              export HOME="$PWD/home-dir"
-              mkdir -p "$HOME"
-            ''
-            + ''
-              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
-              export NIX_CONFIG="extra-experimental-features = flakes"
-              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
-              touch $out
-            ''
-          );
-    };
-  };
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libflake/package.nix b/pkgs/tools/package-management/nix/2_26/src/libflake/package.nix
deleted file mode 100644
index 5240ce5e3965..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libflake/package.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-util,
-  nix-store,
-  nix-fetchers,
-  nix-expr,
-  nlohmann_json,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-flake";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-store
-    nix-util
-    nix-fetchers
-    nix-expr
-    nlohmann_json
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libmain-c/package.nix b/pkgs/tools/package-management/nix/2_26/src/libmain-c/package.nix
deleted file mode 100644
index f019a917d360..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libmain-c/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-util-c,
-  nix-store,
-  nix-store-c,
-  nix-main,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-main-c";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-    (fileset.fileFilter (file: file.hasExt "h") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-util-c
-    nix-store
-    nix-store-c
-    nix-main
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libmain/package.nix b/pkgs/tools/package-management/nix/2_26/src/libmain/package.nix
deleted file mode 100644
index c03697c48dab..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libmain/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  openssl,
-
-  nix-util,
-  nix-store,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-main";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-util
-    nix-store
-    openssl
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libstore-c/package.nix b/pkgs/tools/package-management/nix/2_26/src/libstore-c/package.nix
deleted file mode 100644
index fde17c78e017..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libstore-c/package.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-util-c,
-  nix-store,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-store-c";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-    (fileset.fileFilter (file: file.hasExt "h") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-util-c
-    nix-store
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libstore-test-support/package.nix b/pkgs/tools/package-management/nix/2_26/src/libstore-test-support/package.nix
deleted file mode 100644
index ccac25ee16a2..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libstore-test-support/package.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-util-test-support,
-  nix-store,
-  nix-store-c,
-
-  rapidcheck,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-store-test-support";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-util-test-support
-    nix-store
-    nix-store-c
-    rapidcheck
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libstore-tests/package.nix b/pkgs/tools/package-management/nix/2_26/src/libstore-tests/package.nix
deleted file mode 100644
index b39ee7fa73c0..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libstore-tests/package.nix
+++ /dev/null
@@ -1,95 +0,0 @@
-{
-  lib,
-  buildPackages,
-  stdenv,
-  mkMesonExecutable,
-
-  nix-store,
-  nix-store-c,
-  nix-store-test-support,
-  sqlite,
-
-  rapidcheck,
-  gtest,
-  runCommand,
-
-  # Configuration Options
-
-  version,
-  filesetToSource,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonExecutable (finalAttrs: {
-  pname = "nix-store-tests";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  # Hack for sake of the dev shell
-  passthru.externalBuildInputs = [
-    sqlite
-    rapidcheck
-    gtest
-  ];
-
-  buildInputs = finalAttrs.passthru.externalBuildInputs ++ [
-    nix-store
-    nix-store-c
-    nix-store-test-support
-  ];
-
-  mesonFlags = [
-  ];
-
-  passthru = {
-    tests = {
-      run =
-        let
-          # Some data is shared with the functional tests: they create it,
-          # we consume it.
-          data = filesetToSource {
-            root = ../..;
-            fileset = lib.fileset.unions [
-              ./data
-              ../../tests/functional/derivation
-            ];
-          };
-        in
-        runCommand "${finalAttrs.pname}-run"
-          {
-            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
-          }
-          (
-            lib.optionalString stdenv.hostPlatform.isWindows ''
-              export HOME="$PWD/home-dir"
-              mkdir -p "$HOME"
-            ''
-            + ''
-              export _NIX_TEST_UNIT_DATA=${data + "/src/libstore-tests/data"}
-              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
-              touch $out
-            ''
-          );
-    };
-  };
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libstore/package.nix b/pkgs/tools/package-management/nix/2_26/src/libstore/package.nix
deleted file mode 100644
index 31867d331b92..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libstore/package.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkMesonLibrary,
-
-  unixtools,
-  darwin,
-
-  nix-util,
-  boost,
-  curl,
-  aws-sdk-cpp,
-  libseccomp,
-  nlohmann_json,
-  sqlite,
-
-  busybox-sandbox-shell ? null,
-
-  # Configuration Options
-
-  version,
-
-  embeddedSandboxShell ? stdenv.hostPlatform.isStatic,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-store";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    ./meson.options
-    ./linux/meson.build
-    ./unix/meson.build
-    ./windows/meson.build
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-    (fileset.fileFilter (file: file.hasExt "sb") ./.)
-    (fileset.fileFilter (file: file.hasExt "md") ./.)
-    (fileset.fileFilter (file: file.hasExt "sql") ./.)
-  ];
-
-  nativeBuildInputs = lib.optional embeddedSandboxShell unixtools.hexdump;
-
-  buildInputs =
-    [
-      boost
-      curl
-      sqlite
-    ]
-    ++ lib.optional stdenv.hostPlatform.isLinux libseccomp
-    # There have been issues building these dependencies
-    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.libs.sandbox
-    ++ lib.optional (
-      stdenv.hostPlatform == stdenv.buildPlatform && (stdenv.isLinux || stdenv.isDarwin)
-    ) aws-sdk-cpp;
-
-  propagatedBuildInputs = [
-    nix-util
-    nlohmann_json
-  ];
-
-  mesonFlags =
-    [
-      (lib.mesonEnable "seccomp-sandboxing" stdenv.hostPlatform.isLinux)
-      (lib.mesonBool "embedded-sandbox-shell" embeddedSandboxShell)
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      (lib.mesonOption "sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
-    ];
-
-  env = {
-    # Needed for Meson to find Boost.
-    # https://github.com/NixOS/nixpkgs/issues/86131.
-    BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
-    BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
-  };
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libutil-c/package.nix b/pkgs/tools/package-management/nix/2_26/src/libutil-c/package.nix
deleted file mode 100644
index f26f57775d4f..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libutil-c/package.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-util,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-util-c";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-    (fileset.fileFilter (file: file.hasExt "h") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-util
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libutil-test-support/package.nix b/pkgs/tools/package-management/nix/2_26/src/libutil-test-support/package.nix
deleted file mode 100644
index fafd47c86c5e..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libutil-test-support/package.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  mkMesonLibrary,
-
-  nix-util,
-  nix-util-c,
-
-  rapidcheck,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-util-test-support";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  propagatedBuildInputs = [
-    nix-util
-    nix-util-c
-    rapidcheck
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libutil-tests/package.nix b/pkgs/tools/package-management/nix/2_26/src/libutil-tests/package.nix
deleted file mode 100644
index b8d54b76c42f..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libutil-tests/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  buildPackages,
-  stdenv,
-  mkMesonExecutable,
-
-  nix-util,
-  nix-util-c,
-  nix-util-test-support,
-
-  rapidcheck,
-  gtest,
-  runCommand,
-
-  # Configuration Options
-
-  version,
-  resolvePath,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonExecutable (finalAttrs: {
-  pname = "nix-util-tests";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./meson.build
-    # ./meson.options
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  buildInputs = [
-    nix-util
-    nix-util-c
-    nix-util-test-support
-    rapidcheck
-    gtest
-  ];
-
-  mesonFlags = [
-  ];
-
-  passthru = {
-    tests = {
-      run =
-        runCommand "${finalAttrs.pname}-run"
-          {
-            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
-          }
-          (
-            lib.optionalString stdenv.hostPlatform.isWindows ''
-              export HOME="$PWD/home-dir"
-              mkdir -p "$HOME"
-            ''
-            + ''
-              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
-              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
-              touch $out
-            ''
-          );
-    };
-  };
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/libutil/package.nix b/pkgs/tools/package-management/nix/2_26/src/libutil/package.nix
deleted file mode 100644
index 47dcb54a26f8..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/libutil/package.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkMesonLibrary,
-
-  boost,
-  brotli,
-  libarchive,
-  libcpuid,
-  libsodium,
-  nlohmann_json,
-  openssl,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonLibrary (finalAttrs: {
-  pname = "nix-util";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions [
-    ../../nix-meson-build-support
-    ./nix-meson-build-support
-    ../../.version
-    ./.version
-    ./widecharwidth
-    ./meson.build
-    ./meson.options
-    ./linux/meson.build
-    ./unix/meson.build
-    ./windows/meson.build
-    (fileset.fileFilter (file: file.hasExt "cc") ./.)
-    (fileset.fileFilter (file: file.hasExt "hh") ./.)
-  ];
-
-  buildInputs = [
-    brotli
-    libsodium
-    openssl
-  ] ++ lib.optional stdenv.hostPlatform.isx86_64 libcpuid;
-
-  propagatedBuildInputs = [
-    boost
-    libarchive
-    nlohmann_json
-  ];
-
-  mesonFlags = [
-    (lib.mesonEnable "cpuid" stdenv.hostPlatform.isx86_64)
-  ];
-
-  env = {
-    # Needed for Meson to find Boost.
-    # https://github.com/NixOS/nixpkgs/issues/86131.
-    BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
-    BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
-  };
-
-  meta = {
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/nix/package.nix b/pkgs/tools/package-management/nix/2_26/src/nix/package.nix
deleted file mode 100644
index 40a280437850..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/nix/package.nix
+++ /dev/null
@@ -1,102 +0,0 @@
-{
-  lib,
-  mkMesonExecutable,
-
-  nix-store,
-  nix-expr,
-  nix-main,
-  nix-cmd,
-
-  # Configuration Options
-
-  version,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonExecutable (finalAttrs: {
-  pname = "nix";
-  inherit version;
-
-  workDir = ./.;
-  fileset = fileset.unions (
-    [
-      ../../nix-meson-build-support
-      ./nix-meson-build-support
-      ../../.version
-      ./.version
-      ./meson.build
-      ./meson.options
-
-      # Symbolic links to other dirs
-      ## exes
-      ./build-remote
-      ./doc
-      ./nix-build
-      ./nix-channel
-      ./nix-collect-garbage
-      ./nix-copy-closure
-      ./nix-env
-      ./nix-instantiate
-      ./nix-store
-      ## dirs
-      ./scripts
-      ../../scripts
-      ./misc
-      ../../misc
-
-      # Doc nix files for --help
-      ../../doc/manual/generate-manpage.nix
-      ../../doc/manual/utils.nix
-      ../../doc/manual/generate-settings.nix
-      ../../doc/manual/generate-store-info.nix
-
-      # Other files to be included as string literals
-      ../nix-channel/unpack-channel.nix
-      ../nix-env/buildenv.nix
-      ./get-env.sh
-      ./help-stores.md
-      ../../doc/manual/source/store/types/index.md.in
-      ./profiles.md
-      ../../doc/manual/source/command-ref/files/profiles.md
-
-      # Files
-    ]
-    ++
-      lib.concatMap
-        (dir: [
-          (fileset.fileFilter (file: file.hasExt "cc") dir)
-          (fileset.fileFilter (file: file.hasExt "hh") dir)
-          (fileset.fileFilter (file: file.hasExt "md") dir)
-        ])
-        [
-          ./.
-          ../build-remote
-          ../nix-build
-          ../nix-channel
-          ../nix-collect-garbage
-          ../nix-copy-closure
-          ../nix-env
-          ../nix-instantiate
-          ../nix-store
-        ]
-  );
-
-  buildInputs = [
-    nix-store
-    nix-expr
-    nix-main
-    nix-cmd
-  ];
-
-  mesonFlags = [
-  ];
-
-  meta = {
-    mainProgram = "nix";
-    platforms = lib.platforms.unix ++ lib.platforms.windows;
-  };
-
-})
diff --git a/pkgs/tools/package-management/nix/2_26/src/perl/package.nix b/pkgs/tools/package-management/nix/2_26/src/perl/package.nix
deleted file mode 100644
index d95d13aa9213..000000000000
--- a/pkgs/tools/package-management/nix/2_26/src/perl/package.nix
+++ /dev/null
@@ -1,82 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkMesonDerivation,
-  pkg-config,
-  perl,
-  perlPackages,
-  nix-store,
-  version,
-  curl,
-  bzip2,
-  libsodium,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-perl.pkgs.toPerlModule (
-  mkMesonDerivation (finalAttrs: {
-    pname = "nix-perl";
-    inherit version;
-
-    workDir = ./.;
-    fileset = fileset.unions (
-      [
-        ./.version
-        ../../.version
-        ./MANIFEST
-        ./lib
-        ./meson.build
-        ./meson.options
-      ]
-      ++ lib.optionals finalAttrs.doCheck [
-        ./.yath.rc.in
-        ./t
-      ]
-    );
-
-    nativeBuildInputs = [
-      pkg-config
-      perl
-      curl
-    ];
-
-    buildInputs = [
-      nix-store
-    ] ++ finalAttrs.passthru.externalBuildInputs;
-
-    # Hack for sake of the dev shell
-    passthru.externalBuildInputs = [
-      bzip2
-      libsodium
-    ];
-
-    # `perlPackages.Test2Harness` is marked broken for Darwin
-    doCheck = !stdenv.isDarwin;
-
-    nativeCheckInputs = [
-      perlPackages.Test2Harness
-    ];
-
-    preConfigure =
-      # "Inline" .version so its not a symlink, and includes the suffix
-      ''
-        chmod u+w .version
-        echo ${finalAttrs.version} > .version
-      '';
-
-    mesonFlags = [
-      (lib.mesonOption "dbi_path" "${perlPackages.DBI}/${perl.libPrefix}")
-      (lib.mesonOption "dbd_sqlite_path" "${perlPackages.DBDSQLite}/${perl.libPrefix}")
-      (lib.mesonEnable "tests" finalAttrs.doCheck)
-    ];
-
-    mesonCheckFlags = [
-      "--print-errorlogs"
-    ];
-
-    strictDeps = false;
-  })
-)
diff --git a/pkgs/tools/package-management/nix/2_26/tests/functional/package.nix b/pkgs/tools/package-management/nix/2_26/tests/functional/package.nix
deleted file mode 100644
index c479d6ca38d3..000000000000
--- a/pkgs/tools/package-management/nix/2_26/tests/functional/package.nix
+++ /dev/null
@@ -1,105 +0,0 @@
-{
-  lib,
-  stdenv,
-  mkMesonDerivation,
-
-  meson,
-  ninja,
-  pkg-config,
-
-  jq,
-  git,
-  mercurial,
-  util-linux,
-
-  nix-store,
-  nix-expr,
-  nix-cli,
-
-  busybox-sandbox-shell ? null,
-
-  # Configuration Options
-
-  pname ? "nix-functional-tests",
-  version,
-
-  # For running the functional tests against a different pre-built Nix.
-  test-daemon ? null,
-}:
-
-let
-  inherit (lib) fileset;
-in
-
-mkMesonDerivation (
-  finalAttrs:
-  {
-    inherit pname version;
-
-    workDir = ./.;
-    fileset = fileset.unions [
-      ../../scripts/nix-profile.sh.in
-      ../../.version
-      ../../tests/functional
-      ./.
-    ];
-
-    # Hack for sake of the dev shell
-    passthru.externalNativeBuildInputs =
-      [
-        meson
-        ninja
-        pkg-config
-
-        jq
-        git
-        mercurial
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isLinux [
-        # For various sandboxing tests that needs a statically-linked shell,
-        # etc.
-        busybox-sandbox-shell
-        # For Overlay FS tests need `mount`, `umount`, and `unshare`.
-        # For `script` command (ensuring a TTY)
-        # TODO use `unixtools` to be precise over which executables instead?
-        util-linux
-      ];
-
-    nativeBuildInputs = finalAttrs.passthru.externalNativeBuildInputs ++ [
-      nix-cli
-    ];
-
-    buildInputs = [
-      nix-store
-      nix-expr
-    ];
-
-    preConfigure =
-      # TEMP hack for Meson before make is gone, where
-      # `src/nix-functional-tests` is during the transition a symlink and
-      # not the actual directory directory.
-      ''
-        cd $(readlink -e $PWD)
-        echo $PWD | grep tests/functional
-      '';
-
-    mesonCheckFlags = [
-      "--print-errorlogs"
-    ];
-
-    doCheck = true;
-
-    installPhase = ''
-      mkdir $out
-    '';
-
-    meta = {
-      platforms = lib.platforms.unix;
-    };
-
-  }
-  // lib.optionalAttrs (test-daemon != null) {
-    NIX_DAEMON_PACKAGE = test-daemon;
-    _NIX_TEST_CLIENT_VERSION = nix-cli.version;
-  }
-)
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/.version b/pkgs/tools/package-management/nix/vendor/2_26/.version
new file mode 100644
index 000000000000..53effa101a05
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/.version
@@ -0,0 +1 @@
+2.26.1
\ No newline at end of file
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
new file mode 100644
index 000000000000..6889ff1edad0
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchFromGitHub,
+  splicePackages,
+  generateSplicesForMkScope,
+  newScope,
+  pkgs,
+  stdenv,
+  libgit2-thin-packfile,
+  ...
+}:
+let
+  officialRelease = true;
+  src = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./source.json));
+
+  # A new scope, so that we can use `callPackage` to inject our own interdependencies
+  # without "polluting" the top level "`pkgs`" attrset.
+  # This also has the benefit of providing us with a distinct set of packages
+  # we can iterate over.
+  nixComponents =
+    lib.makeScopeWithSplicing'
+      {
+        inherit splicePackages;
+        inherit (nixDependencies) newScope;
+      }
+      {
+        otherSplices = generateSplicesForMkScope "nixComponents";
+        f = import ./packaging/components.nix {
+          inherit
+            lib
+            officialRelease
+            pkgs
+            src
+            stdenv
+            ;
+        };
+      };
+
+  # The dependencies are in their own scope, so that they don't have to be
+  # in Nixpkgs top level `pkgs` or `nixComponents`.
+  nixDependencies =
+    lib.makeScopeWithSplicing'
+      {
+        inherit splicePackages;
+        inherit newScope; # layered directly on pkgs, unlike nixComponents above
+      }
+      {
+        otherSplices = generateSplicesForMkScope "nixDependencies";
+        f = import ./dependencies.nix {
+          inherit pkgs;
+          inherit stdenv;
+          inherit libgit2-thin-packfile;
+        };
+      };
+in
+(nixComponents.overrideSource src).nix-everything
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/dependencies.nix b/pkgs/tools/package-management/nix/vendor/2_26/dependencies.nix
new file mode 100644
index 000000000000..ca8d928cad56
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/dependencies.nix
@@ -0,0 +1,50 @@
+# These overrides are applied to the dependencies of the Nix components.
+
+{
+  # The raw Nixpkgs, not affected by this scope
+  pkgs,
+
+  stdenv,
+  libgit2-thin-packfile,
+}:
+
+let
+  prevStdenv = stdenv;
+in
+
+let
+  stdenv = if prevStdenv.isDarwin && prevStdenv.isx86_64 then darwinStdenv else prevStdenv;
+
+  # Fix the following error with the default x86_64-darwin SDK:
+  #
+  #     error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
+  #
+  # Despite the use of the 10.13 deployment target here, the aligned
+  # allocation function Clang uses with this setting actually works
+  # all the way back to 10.6.
+  darwinStdenv = pkgs.overrideSDK prevStdenv { darwinMinVersion = "10.13"; };
+in
+scope: {
+  inherit stdenv;
+  inherit libgit2-thin-packfile;
+
+  aws-sdk-cpp =
+    (pkgs.aws-sdk-cpp.override {
+      apis = [
+        "s3"
+        "transfer"
+      ];
+      customMemoryManagement = false;
+    }).overrideAttrs
+      {
+        # only a stripped down version is built, which takes a lot less resources
+        # to build, so we don't need a "big-parallel" machine.
+        requiredSystemFeatures = [ ];
+      };
+
+  boehmgc = pkgs.boehmgc.override {
+    enableLargeConfig = true;
+  };
+
+  libgit2 = libgit2-thin-packfile;
+}
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/doc/manual/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/doc/manual/package.nix
new file mode 100644
index 000000000000..8f5d0dfe1370
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/doc/manual/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  mkMesonDerivation,
+
+  meson,
+  ninja,
+  lowdown-unsandboxed,
+  mdbook,
+  mdbook-linkcheck,
+  jq,
+  python3,
+  rsync,
+  nix-cli,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonDerivation (finalAttrs: {
+  pname = "nix-manual";
+  inherit version;
+
+  workDir = ./.;
+  fileset =
+    fileset.difference
+      (fileset.unions [
+        ../../.version
+        # Too many different types of files to filter for now
+        ../../doc/manual
+        ./.
+      ])
+      # Do a blacklist instead
+      ../../doc/manual/package.nix;
+
+  # TODO the man pages should probably be separate
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  # Hack for sake of the dev shell
+  passthru.externalNativeBuildInputs = [
+    meson
+    ninja
+    (lib.getBin lowdown-unsandboxed)
+    mdbook
+    mdbook-linkcheck
+    jq
+    python3
+    rsync
+  ];
+
+  nativeBuildInputs = finalAttrs.passthru.externalNativeBuildInputs ++ [
+    nix-cli
+  ];
+
+  preConfigure = ''
+    chmod u+w ./.version
+    echo ${finalAttrs.version} > ./.version
+  '';
+
+  postInstall = ''
+    mkdir -p ''$out/nix-support
+    echo "doc manual ''$out/share/doc/nix/manual" >> ''$out/nix-support/hydra-build-products
+  '';
+
+  meta = {
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
new file mode 100644
index 000000000000..b964bd3f28e6
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/packaging/components.nix
@@ -0,0 +1,389 @@
+{
+  lib,
+  pkgs,
+  src,
+  stdenv,
+  officialRelease,
+}:
+
+scope:
+
+let
+  inherit (scope)
+    callPackage
+    ;
+  inherit (pkgs.buildPackages)
+    meson
+    ninja
+    pkg-config
+    ;
+
+  baseVersion = lib.fileContents ../.version;
+
+  versionSuffix = lib.optionalString (!officialRelease) "pre";
+
+  fineVersionSuffix =
+    lib.optionalString (!officialRelease)
+      "pre${
+        builtins.substring 0 8 (src.lastModifiedDate or src.lastModified or "19700101")
+      }_${src.shortRev or "dirty"}";
+
+  fineVersion = baseVersion + fineVersionSuffix;
+
+  root = ../.;
+
+  # Indirection for Nixpkgs to override when package.nix files are vendored
+  filesetToSource = lib.fileset.toSource;
+
+  /**
+    Given a set of layers, create a mkDerivation-like function
+  */
+  mkPackageBuilder =
+    exts: userFn: stdenv.mkDerivation (lib.extends (lib.composeManyExtensions exts) userFn);
+
+  setVersionLayer = finalAttrs: prevAttrs: {
+    preConfigure =
+      prevAttrs.prevAttrs or ""
+      +
+        # Update the repo-global .version file.
+        # Symlink ./.version points there, but by default only workDir is writable.
+        ''
+          chmod u+w ./.version
+          echo ${finalAttrs.version} > ./.version
+        '';
+  };
+
+  localSourceLayer =
+    finalAttrs: prevAttrs:
+    let
+      workDirPath =
+        # Ideally we'd pick finalAttrs.workDir, but for now `mkDerivation` has
+        # the requirement that everything except passthru and meta must be
+        # serialized by mkDerivation, which doesn't work for this.
+        prevAttrs.workDir;
+
+      workDirSubpath = lib.path.removePrefix root workDirPath;
+      sources =
+        assert prevAttrs.fileset._type == "fileset";
+        prevAttrs.fileset;
+      src = lib.fileset.toSource {
+        fileset = sources;
+        inherit root;
+      };
+
+    in
+    {
+      sourceRoot = "${src.name}/" + workDirSubpath;
+      inherit src;
+
+      # Clear what `derivation` can't/shouldn't serialize; see prevAttrs.workDir.
+      fileset = null;
+      workDir = null;
+    };
+
+  resolveRelPath = p: lib.path.removePrefix root p;
+
+  makeFetchedSourceLayer =
+    finalScope: finalAttrs: prevAttrs:
+    let
+      workDirPath =
+        # Ideally we'd pick finalAttrs.workDir, but for now `mkDerivation` has
+        # the requirement that everything except passthru and meta must be
+        # serialized by mkDerivation, which doesn't work for this.
+        prevAttrs.workDir;
+
+      workDirSubpath = resolveRelPath workDirPath;
+
+    in
+    {
+      sourceRoot = "${finalScope.patchedSrc.name}/" + workDirSubpath;
+      src = finalScope.patchedSrc;
+      version =
+        let
+          n = lib.length finalScope.patches;
+        in
+        if n == 0 then prevAttrs.version else prevAttrs.version + "+${toString n}";
+
+      # Clear what `derivation` can't/shouldn't serialize; see prevAttrs.workDir.
+      fileset = null;
+      workDir = null;
+    };
+
+  mesonLayer = finalAttrs: prevAttrs: {
+    # NOTE:
+    # As of https://github.com/NixOS/nixpkgs/blob/8baf8241cea0c7b30e0b8ae73474cb3de83c1a30/pkgs/by-name/me/meson/setup-hook.sh#L26,
+    # `mesonBuildType` defaults to `plain` if not specified. We want our Nix-built binaries to be optimized by default.
+    # More on build types here: https://mesonbuild.com/Builtin-options.html#details-for-buildtype.
+    mesonBuildType = "release";
+    # NOTE:
+    # Users who are debugging Nix builds are expected to set the environment variable `mesonBuildType`, per the
+    # guidance in https://github.com/NixOS/nix/blob/8a3fc27f1b63a08ac983ee46435a56cf49ebaf4a/doc/manual/source/development/debugging.md?plain=1#L10.
+    # For this reason, we don't want to refer to `finalAttrs.mesonBuildType` here, but rather use the environment variable.
+    preConfigure =
+      prevAttrs.preConfigure or ""
+      +
+        lib.optionalString
+          (
+            !stdenv.hostPlatform.isWindows
+            # build failure
+            && !stdenv.hostPlatform.isStatic
+            # LTO breaks exception handling on x86-64-darwin.
+            && stdenv.system != "x86_64-darwin"
+          )
+          ''
+            case "$mesonBuildType" in
+            release|minsize) appendToVar mesonFlags "-Db_lto=true"  ;;
+            *)               appendToVar mesonFlags "-Db_lto=false" ;;
+            esac
+          '';
+    nativeBuildInputs = [
+      meson
+      ninja
+    ] ++ prevAttrs.nativeBuildInputs or [ ];
+    mesonCheckFlags = prevAttrs.mesonCheckFlags or [ ] ++ [
+      "--print-errorlogs"
+    ];
+  };
+
+  mesonBuildLayer = finalAttrs: prevAttrs: {
+    nativeBuildInputs = prevAttrs.nativeBuildInputs or [ ] ++ [
+      pkg-config
+    ];
+    separateDebugInfo = !stdenv.hostPlatform.isStatic;
+    hardeningDisable = lib.optional stdenv.hostPlatform.isStatic "pie";
+    env =
+      prevAttrs.env or { }
+      // lib.optionalAttrs (
+        stdenv.isLinux
+        && !(stdenv.hostPlatform.isStatic && stdenv.system == "aarch64-linux")
+        && !(stdenv.hostPlatform.useLLVM or false)
+      ) { LDFLAGS = "-fuse-ld=gold"; };
+  };
+
+  mesonLibraryLayer = finalAttrs: prevAttrs: {
+    outputs = prevAttrs.outputs or [ "out" ] ++ [ "dev" ];
+  };
+
+  # Work around weird `--as-needed` linker behavior with BSD, see
+  # https://github.com/mesonbuild/meson/issues/3593
+  bsdNoLinkAsNeeded =
+    finalAttrs: prevAttrs:
+    lib.optionalAttrs stdenv.hostPlatform.isBSD {
+      mesonFlags = [ (lib.mesonBool "b_asneeded" false) ] ++ prevAttrs.mesonFlags or [ ];
+    };
+
+  nixDefaultsLayer = finalAttrs: prevAttrs: {
+    strictDeps = prevAttrs.strictDeps or true;
+    enableParallelBuilding = true;
+    pos = builtins.unsafeGetAttrPos "pname" prevAttrs;
+    meta = prevAttrs.meta or { } // {
+      homepage = prevAttrs.meta.homepage or "https://nixos.org/nix";
+      longDescription =
+        prevAttrs.longDescription or ''
+          Nix is a powerful package manager for mainly Linux and other Unix systems that
+          makes package management reliable and reproducible. It provides atomic
+          upgrades and rollbacks, side-by-side installation of multiple versions of
+          a package, multi-user package management and easy setup of build
+          environments.
+        '';
+      license = prevAttrs.meta.license or lib.licenses.lgpl21Plus;
+      maintainers = prevAttrs.meta.maintainers or [ ] ++ lib.teams.nix.members;
+      platforms = prevAttrs.meta.platforms or (lib.platforms.unix ++ lib.platforms.windows);
+    };
+  };
+
+  /**
+    Append patches to the source layer.
+  */
+  appendPatches =
+    scope: patches:
+    scope.overrideScope (
+      finalScope: prevScope: {
+        patches = prevScope.patches ++ patches;
+      }
+    );
+
+in
+
+# This becomes the pkgs.nixComponents attribute set
+{
+  version = baseVersion + versionSuffix;
+  inherit versionSuffix;
+  maintainers = lib.teams.nix.members;
+
+  inherit filesetToSource;
+
+  /**
+    A user-provided extension function to apply to each component derivation.
+  */
+  mesonComponentOverrides = finalAttrs: prevAttrs: { };
+
+  /**
+    An overridable derivation layer for handling the sources.
+  */
+  sourceLayer = localSourceLayer;
+
+  /**
+    Resolve a path value to either itself or a path in the `src`, depending
+    whether `overrideSource` was called.
+  */
+  resolvePath = p: p;
+
+  /**
+    Apply an extension function (i.e. overlay-shaped) to all component derivations.
+  */
+  overrideAllMesonComponents =
+    f:
+    scope.overrideScope (
+      finalScope: prevScope: {
+        mesonComponentOverrides = lib.composeExtensions scope.mesonComponentOverrides f;
+      }
+    );
+
+  /**
+    Provide an alternate source. This allows the expressions to be vendored without copying the sources,
+    but it does make the build non-granular; all components will use a complete source.
+
+    Packaging expressions will be ignored.
+  */
+  overrideSource =
+    src:
+    scope.overrideScope (
+      finalScope: prevScope: {
+        sourceLayer = makeFetchedSourceLayer finalScope;
+        /**
+          Unpatched source for the build of Nix. Packaging expressions will be ignored.
+        */
+        src = src;
+        /**
+          Patches for the whole Nix source. Changes to packaging expressions will be ignored.
+        */
+        patches = [ ];
+        /**
+          Fetched and patched source to be used in component derivations.
+        */
+        patchedSrc =
+          if finalScope.patches == [ ] then
+            src
+          else
+            pkgs.buildPackages.srcOnly (
+              pkgs.buildPackages.stdenvNoCC.mkDerivation {
+                name = "${finalScope.src.name or "nix-source"}-patched";
+                inherit (finalScope) src patches;
+              }
+            );
+
+        resolvePath = p: finalScope.patchedSrc + "/${resolveRelPath p}";
+        filesetToSource = { root, fileset }: finalScope.resolvePath root;
+
+        appendPatches = appendPatches finalScope;
+      }
+    );
+
+  /**
+    Append patches to be applied to the whole Nix source.
+    This affects all components.
+
+    Changes to the packaging expressions will be ignored.
+  */
+  appendPatches =
+    patches:
+    # switch to "fetched" source first, so that patches apply to the whole tree.
+    (scope.overrideSource "${./..}").appendPatches patches;
+
+  mkMesonDerivation = mkPackageBuilder [
+    nixDefaultsLayer
+    scope.sourceLayer
+    setVersionLayer
+    mesonLayer
+    scope.mesonComponentOverrides
+  ];
+  mkMesonExecutable = mkPackageBuilder [
+    nixDefaultsLayer
+    bsdNoLinkAsNeeded
+    scope.sourceLayer
+    setVersionLayer
+    mesonLayer
+    mesonBuildLayer
+    scope.mesonComponentOverrides
+  ];
+  mkMesonLibrary = mkPackageBuilder [
+    nixDefaultsLayer
+    bsdNoLinkAsNeeded
+    scope.sourceLayer
+    mesonLayer
+    setVersionLayer
+    mesonBuildLayer
+    mesonLibraryLayer
+    scope.mesonComponentOverrides
+  ];
+
+  nix-util = callPackage ../src/libutil/package.nix { };
+  nix-util-c = callPackage ../src/libutil-c/package.nix { };
+  nix-util-test-support = callPackage ../src/libutil-test-support/package.nix { };
+  nix-util-tests = callPackage ../src/libutil-tests/package.nix { };
+
+  nix-store = callPackage ../src/libstore/package.nix { };
+  nix-store-c = callPackage ../src/libstore-c/package.nix { };
+  nix-store-test-support = callPackage ../src/libstore-test-support/package.nix { };
+  nix-store-tests = callPackage ../src/libstore-tests/package.nix { };
+
+  nix-fetchers = callPackage ../src/libfetchers/package.nix { };
+  nix-fetchers-tests = callPackage ../src/libfetchers-tests/package.nix { };
+
+  nix-expr = callPackage ../src/libexpr/package.nix { };
+  nix-expr-c = callPackage ../src/libexpr-c/package.nix { };
+  nix-expr-test-support = callPackage ../src/libexpr-test-support/package.nix { };
+  nix-expr-tests = callPackage ../src/libexpr-tests/package.nix { };
+
+  nix-flake = callPackage ../src/libflake/package.nix { };
+  nix-flake-c = callPackage ../src/libflake-c/package.nix { };
+  nix-flake-tests = callPackage ../src/libflake-tests/package.nix { };
+
+  nix-main = callPackage ../src/libmain/package.nix { };
+  nix-main-c = callPackage ../src/libmain-c/package.nix { };
+
+  nix-cmd = callPackage ../src/libcmd/package.nix { };
+
+  nix-cli = callPackage ../src/nix/package.nix { version = fineVersion; };
+
+  nix-functional-tests = callPackage ../tests/functional/package.nix {
+    version = fineVersion;
+  };
+
+  nix-manual = callPackage ../doc/manual/package.nix { version = fineVersion; };
+  nix-internal-api-docs = callPackage ../src/internal-api-docs/package.nix { version = fineVersion; };
+  nix-external-api-docs = callPackage ../src/external-api-docs/package.nix { version = fineVersion; };
+
+  nix-perl-bindings = callPackage ../src/perl/package.nix { };
+
+  nix-everything = callPackage ../packaging/everything.nix { } // {
+    # Note: no `passthru.overrideAllMesonComponents`
+    #       This would propagate into `nix.overrideAttrs f`, but then discard
+    #       `f` when `.overrideAllMesonComponents` is used.
+    #       Both "methods" should be views on the same fixpoint overriding mechanism
+    #       for that to work. For now, we intentionally don't support the broken
+    #       two-fixpoint solution.
+    /**
+      Apply an extension function (i.e. overlay-shaped) to all component derivations, and return the nix package.
+    */
+    overrideAllMesonComponents = f: (scope.overrideAllMesonComponents f).nix-everything;
+
+    /**
+      Append patches to be applied to the whole Nix source.
+      This affects all components.
+
+      Changes to the packaging expressions will be ignored.
+    */
+    appendPatches = ps: (scope.appendPatches ps).nix-everything;
+
+    /**
+      Provide an alternate source. This allows the expressions to be vendored without copying the sources,
+      but it does make the build non-granular; all components will use a complete source.
+
+      Packaging expressions will be ignored.
+    */
+    overrideSource = src: (scope.overrideSource src).nix-everything;
+
+  };
+}
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
new file mode 100644
index 000000000000..0ff50ab5862c
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/packaging/everything.nix
@@ -0,0 +1,242 @@
+{
+  lib,
+  stdenv,
+  lndir,
+  buildEnv,
+
+  nix-util,
+  nix-util-c,
+  nix-util-tests,
+
+  nix-store,
+  nix-store-c,
+  nix-store-tests,
+
+  nix-fetchers,
+  nix-fetchers-tests,
+
+  nix-expr,
+  nix-expr-c,
+  nix-expr-tests,
+
+  nix-flake,
+  nix-flake-c,
+  nix-flake-tests,
+
+  nix-main,
+  nix-main-c,
+
+  nix-cmd,
+
+  nix-cli,
+
+  nix-functional-tests,
+
+  nix-manual,
+  nix-internal-api-docs,
+  nix-external-api-docs,
+
+  nix-perl-bindings,
+
+  testers,
+
+  patchedSrc ? null,
+}:
+
+let
+  libs =
+    {
+      inherit
+        nix-util
+        nix-util-c
+        nix-store
+        nix-store-c
+        nix-fetchers
+        nix-expr
+        nix-expr-c
+        nix-flake
+        nix-flake-c
+        nix-main
+        nix-main-c
+        nix-cmd
+        ;
+    }
+    // lib.optionalAttrs
+      (!stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      {
+        # Currently fails in static build
+        inherit
+          nix-perl-bindings
+          ;
+      };
+
+  devdoc = buildEnv {
+    name = "nix-${nix-cli.version}-devdoc";
+    paths = [
+      nix-internal-api-docs
+      nix-external-api-docs
+    ];
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nix";
+  version = nix-cli.version;
+
+  /**
+    This package uses a multi-output derivation, even though some outputs could
+    have been provided directly by the constituent component that provides it.
+
+    This is because not all tooling handles packages composed of arbitrary
+    outputs yet. This includes nix itself, https://github.com/NixOS/nix/issues/6507.
+
+    `devdoc` is also available, but not listed here, because this attribute is
+    not an output of the same derivation that provides `out`, `dev`, etc.
+  */
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  /**
+    Unpacking is handled in this package's constituent components
+  */
+  dontUnpack = true;
+  /**
+    Building is handled in this package's constituent components
+  */
+  dontBuild = true;
+
+  /**
+    `doCheck` controles whether tests are added as build gate for the combined package.
+    This includes both the unit tests and the functional tests, but not the
+    integration tests that run in CI (the flake's `hydraJobs` and some of the `checks`).
+  */
+  doCheck = true;
+
+  /**
+    `fixupPhase` currently doesn't understand that a symlink output isn't writable.
+
+    We don't compile or link anything in this derivation, so fixups aren't needed.
+  */
+  dontFixup = true;
+
+  checkInputs =
+    [
+      # Make sure the unit tests have passed
+      nix-util-tests.tests.run
+      nix-store-tests.tests.run
+      nix-expr-tests.tests.run
+      nix-fetchers-tests.tests.run
+      nix-flake-tests.tests.run
+
+      # Make sure the functional tests have passed
+      nix-functional-tests
+    ]
+    ++ lib.optionals
+      (!stdenv.hostPlatform.isStatic && stdenv.buildPlatform.canExecute stdenv.hostPlatform)
+      [
+        # Perl currently fails in static build
+        # TODO: Split out tests into a separate derivation?
+        nix-perl-bindings
+      ];
+
+  nativeBuildInputs = [
+    lndir
+  ];
+
+  installPhase =
+    let
+      devPaths = lib.mapAttrsToList (_k: lib.getDev) finalAttrs.finalPackage.libs;
+    in
+    ''
+      mkdir -p $out $dev/nix-support $doc $man
+
+      # Custom files
+      echo $libs >> $dev/nix-support/propagated-build-inputs
+      echo ${nix-cli} ${lib.escapeShellArgs devPaths} >> $dev/nix-support/propagated-build-inputs
+
+      # Merged outputs
+      lndir ${nix-cli} $out
+
+      for lib in ${lib.escapeShellArgs devPaths}; do
+        lndir $lib $dev
+      done
+
+      # Forwarded outputs
+      ln -s ${nix-manual} $doc
+      ln -s ${nix-manual.man} $man
+    '';
+
+  passthru = {
+    inherit (nix-cli) version;
+    src = patchedSrc;
+
+    /**
+      These are the libraries that are part of the Nix project. They are used
+      by the Nix CLI and other tools.
+
+      If you need to use these libraries in your project, we recommend to use
+      the `-c` C API libraries exclusively, if possible.
+
+      We also recommend that you build the complete package to ensure that the unit tests pass.
+      You could do this in CI, or by passing it in an unused environment variable. e.g in a `mkDerivation` call:
+
+      ```nix
+        buildInputs = [ nix.libs.nix-util-c nix.libs.nix-store-c ];
+        # Make sure the nix libs we use are ok
+        unusedInputsForTests = [ nix ];
+        disallowedReferences = nix.all;
+      ```
+    */
+    inherit libs;
+
+    /**
+      Developer documentation for `nix`, in `share/doc/nix/{internal,external}-api/`.
+
+      This is not a proper output; see `outputs` for context.
+    */
+    inherit devdoc;
+
+    /**
+      Extra tests that test this package, but do not run as part of the build.
+      See <https://nixos.org/manual/nixpkgs/stable/index.html#var-passthru-tests>
+    */
+    tests = {
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+      };
+    };
+  };
+
+  meta = {
+    mainProgram = "nix";
+    description = "The Nix package manager";
+    longDescription = nix-cli.meta.longDescription;
+    homepage = nix-cli.meta.homepage;
+    license = nix-cli.meta.license;
+    maintainers = lib.teams.nix.members;
+    platforms = nix-cli.meta.platforms;
+    outputsToInstall = [
+      "out"
+      "man"
+    ];
+    pkgConfigModules = [
+      "nix-cmd"
+      "nix-expr"
+      "nix-expr-c"
+      "nix-fetchers"
+      "nix-flake"
+      "nix-flake-c"
+      "nix-main"
+      "nix-main-c"
+      "nix-store"
+      "nix-store-c"
+      "nix-util"
+      "nix-util-c"
+    ];
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/source.json b/pkgs/tools/package-management/nix/vendor/2_26/source.json
new file mode 100644
index 000000000000..09afd9c0640f
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/source.json
@@ -0,0 +1,6 @@
+{
+    "owner": "NixOS",
+    "repo": "nix",
+    "rev": "36bd92736faaf81c6af3dff8f560963eb4e76b14",
+    "hash": "sha256-1T7WRNfUMsiiNB77BuHElzjavguL8oJx+wBtfMcobq8="
+}
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/external-api-docs/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/external-api-docs/package.nix
new file mode 100644
index 000000000000..b194e16d4608
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/external-api-docs/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  mkMesonDerivation,
+
+  doxygen,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonDerivation (finalAttrs: {
+  pname = "nix-external-api-docs";
+  inherit version;
+
+  workDir = ./.;
+  fileset =
+    let
+      cpp = fileset.fileFilter (file: file.hasExt "cc" || file.hasExt "h");
+    in
+    fileset.unions [
+      ./.version
+      ../../.version
+      ./meson.build
+      ./doxygen.cfg.in
+      ./README.md
+      # Source is not compiled, but still must be available for Doxygen
+      # to gather comments.
+      (cpp ../libexpr-c)
+      (cpp ../libflake-c)
+      (cpp ../libstore-c)
+      (cpp ../libutil-c)
+    ];
+
+  nativeBuildInputs = [
+    doxygen
+  ];
+
+  preConfigure = ''
+    chmod u+w ./.version
+    echo ${finalAttrs.version} > ./.version
+  '';
+
+  postInstall = ''
+    mkdir -p ''${!outputDoc}/nix-support
+    echo "doc external-api-docs $out/share/doc/nix/external-api/html" >> ''${!outputDoc}/nix-support/hydra-build-products
+  '';
+
+  meta = {
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/internal-api-docs/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/internal-api-docs/package.nix
new file mode 100644
index 000000000000..6c4f354aee5c
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/internal-api-docs/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  mkMesonDerivation,
+
+  doxygen,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonDerivation (finalAttrs: {
+  pname = "nix-internal-api-docs";
+  inherit version;
+
+  workDir = ./.;
+  fileset =
+    let
+      cpp = fileset.fileFilter (file: file.hasExt "cc" || file.hasExt "hh");
+    in
+    fileset.unions [
+      ./.version
+      ../../.version
+      ./meson.build
+      ./doxygen.cfg.in
+      # Source is not compiled, but still must be available for Doxygen
+      # to gather comments.
+      (cpp ../.)
+    ];
+
+  nativeBuildInputs = [
+    doxygen
+  ];
+
+  preConfigure = ''
+    chmod u+w ./.version
+    echo ${finalAttrs.version} > ./.version
+  '';
+
+  postInstall = ''
+    mkdir -p ''${!outputDoc}/nix-support
+    echo "doc internal-api-docs $out/share/doc/nix/internal-api/html" >> ''${!outputDoc}/nix-support/hydra-build-products
+  '';
+
+  meta = {
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libcmd/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libcmd/package.nix
new file mode 100644
index 000000000000..d459d1c20fb5
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libcmd/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  mkMesonLibrary,
+
+  nix-util,
+  nix-store,
+  nix-fetchers,
+  nix-expr,
+  nix-flake,
+  nix-main,
+  editline,
+  readline,
+  lowdown,
+  nlohmann_json,
+
+  # Configuration Options
+
+  version,
+
+  # Whether to enable Markdown rendering in the Nix binary.
+  enableMarkdown ? !stdenv.hostPlatform.isWindows,
+
+  # Which interactive line editor library to use for Nix's repl.
+  #
+  # Currently supported choices are:
+  #
+  # - editline (default)
+  # - readline
+  readlineFlavor ? if stdenv.hostPlatform.isWindows then "readline" else "editline",
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-cmd";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  buildInputs = [
+    ({ inherit editline readline; }.${readlineFlavor})
+  ] ++ lib.optional enableMarkdown lowdown;
+
+  propagatedBuildInputs = [
+    nix-util
+    nix-store
+    nix-fetchers
+    nix-expr
+    nix-flake
+    nix-main
+    nlohmann_json
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "markdown" enableMarkdown)
+    (lib.mesonOption "readline-flavor" readlineFlavor)
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-c/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-c/package.nix
new file mode 100644
index 000000000000..694fbc1fe789
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-c/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-store-c,
+  nix-expr,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-expr-c";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+    (fileset.fileFilter (file: file.hasExt "h") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-store-c
+    nix-expr
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-test-support/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-test-support/package.nix
new file mode 100644
index 000000000000..44b0ff386313
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-test-support/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-store-test-support,
+  nix-expr,
+  nix-expr-c,
+
+  rapidcheck,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-util-test-support";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-store-test-support
+    nix-expr
+    nix-expr-c
+    rapidcheck
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-tests/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-tests/package.nix
new file mode 100644
index 000000000000..51d52e935bf5
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr-tests/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPackages,
+  stdenv,
+  mkMesonExecutable,
+
+  nix-expr,
+  nix-expr-c,
+  nix-expr-test-support,
+
+  rapidcheck,
+  gtest,
+  runCommand,
+
+  # Configuration Options
+
+  version,
+  resolvePath,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonExecutable (finalAttrs: {
+  pname = "nix-expr-tests";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  buildInputs = [
+    nix-expr
+    nix-expr-c
+    nix-expr-test-support
+    rapidcheck
+    gtest
+  ];
+
+  mesonFlags = [
+  ];
+
+  passthru = {
+    tests = {
+      run =
+        runCommand "${finalAttrs.pname}-run"
+          {
+            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
+          }
+          (
+            lib.optionalString stdenv.hostPlatform.isWindows ''
+              export HOME="$PWD/home-dir"
+              mkdir -p "$HOME"
+            ''
+            + ''
+              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
+              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
+              touch $out
+            ''
+          );
+    };
+  };
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr/package.nix
new file mode 100644
index 000000000000..533dae9f253c
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libexpr/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  stdenv,
+  mkMesonLibrary,
+
+  bison,
+  flex,
+  cmake, # for resolving toml11 dep
+
+  nix-util,
+  nix-store,
+  nix-fetchers,
+  boost,
+  boehmgc,
+  nlohmann_json,
+  toml11,
+
+  # Configuration Options
+
+  version,
+
+  # Whether to use garbage collection for the Nix language evaluator.
+  #
+  # If it is disabled, we just leak memory, but this is not as bad as it
+  # sounds so long as evaluation just takes places within short-lived
+  # processes. (When the process exits, the memory is reclaimed; it is
+  # only leaked *within* the process.)
+  #
+  # Temporarily disabled on Windows because the `GC_throw_bad_alloc`
+  # symbol is missing during linking.
+  enableGC ? !stdenv.hostPlatform.isWindows,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-expr";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    ./meson.options
+    ./primops/meson.build
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+    ./lexer.l
+    ./parser.y
+    (fileset.difference (fileset.fileFilter (file: file.hasExt "nix") ./.) ./package.nix)
+  ];
+
+  nativeBuildInputs = [
+    bison
+    flex
+    cmake
+  ];
+
+  buildInputs = [
+    toml11
+  ];
+
+  propagatedBuildInputs = [
+    nix-util
+    nix-store
+    nix-fetchers
+  ] ++ finalAttrs.passthru.externalPropagatedBuildInputs;
+
+  # Hack for sake of the dev shell
+  passthru.externalPropagatedBuildInputs = [
+    boost
+    nlohmann_json
+  ] ++ lib.optional enableGC boehmgc;
+
+  mesonFlags = [
+    (lib.mesonEnable "gc" enableGC)
+  ];
+
+  env = {
+    # Needed for Meson to find Boost.
+    # https://github.com/NixOS/nixpkgs/issues/86131.
+    BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
+    BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
+  };
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libfetchers-tests/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libfetchers-tests/package.nix
new file mode 100644
index 000000000000..1e379fc5ade2
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libfetchers-tests/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPackages,
+  stdenv,
+  mkMesonExecutable,
+
+  nix-fetchers,
+  nix-store-test-support,
+
+  rapidcheck,
+  gtest,
+  runCommand,
+
+  # Configuration Options
+
+  version,
+  resolvePath,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonExecutable (finalAttrs: {
+  pname = "nix-fetchers-tests";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  buildInputs = [
+    nix-fetchers
+    nix-store-test-support
+    rapidcheck
+    gtest
+  ];
+
+  mesonFlags = [
+  ];
+
+  passthru = {
+    tests = {
+      run =
+        runCommand "${finalAttrs.pname}-run"
+          {
+            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
+          }
+          (
+            lib.optionalString stdenv.hostPlatform.isWindows ''
+              export HOME="$PWD/home-dir"
+              mkdir -p "$HOME"
+            ''
+            + ''
+              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
+              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
+              touch $out
+            ''
+          );
+    };
+  };
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libfetchers/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libfetchers/package.nix
new file mode 100644
index 000000000000..3f52e987800e
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libfetchers/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-util,
+  nix-store,
+  nlohmann_json,
+  libgit2,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-fetchers";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  buildInputs = [
+    libgit2
+  ];
+
+  propagatedBuildInputs = [
+    nix-store
+    nix-util
+    nlohmann_json
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libflake-c/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libflake-c/package.nix
new file mode 100644
index 000000000000..1149508523e9
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libflake-c/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-store-c,
+  nix-expr-c,
+  nix-flake,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-flake-c";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+    (fileset.fileFilter (file: file.hasExt "h") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-expr-c
+    nix-store-c
+    nix-flake
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libflake-tests/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libflake-tests/package.nix
new file mode 100644
index 000000000000..714f3791ad90
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libflake-tests/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPackages,
+  stdenv,
+  mkMesonExecutable,
+
+  nix-flake,
+  nix-flake-c,
+  nix-expr-test-support,
+
+  rapidcheck,
+  gtest,
+  runCommand,
+
+  # Configuration Options
+
+  version,
+  resolvePath,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonExecutable (finalAttrs: {
+  pname = "nix-flake-tests";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  buildInputs = [
+    nix-flake
+    nix-flake-c
+    nix-expr-test-support
+    rapidcheck
+    gtest
+  ];
+
+  mesonFlags = [
+  ];
+
+  passthru = {
+    tests = {
+      run =
+        runCommand "${finalAttrs.pname}-run"
+          {
+            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
+          }
+          (
+            lib.optionalString stdenv.hostPlatform.isWindows ''
+              export HOME="$PWD/home-dir"
+              mkdir -p "$HOME"
+            ''
+            + ''
+              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
+              export NIX_CONFIG="extra-experimental-features = flakes"
+              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
+              touch $out
+            ''
+          );
+    };
+  };
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libflake/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libflake/package.nix
new file mode 100644
index 000000000000..5240ce5e3965
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libflake/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-util,
+  nix-store,
+  nix-fetchers,
+  nix-expr,
+  nlohmann_json,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-flake";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-store
+    nix-util
+    nix-fetchers
+    nix-expr
+    nlohmann_json
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libmain-c/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libmain-c/package.nix
new file mode 100644
index 000000000000..f019a917d360
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libmain-c/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-util-c,
+  nix-store,
+  nix-store-c,
+  nix-main,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-main-c";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+    (fileset.fileFilter (file: file.hasExt "h") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-util-c
+    nix-store
+    nix-store-c
+    nix-main
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libmain/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libmain/package.nix
new file mode 100644
index 000000000000..c03697c48dab
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libmain/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  openssl,
+
+  nix-util,
+  nix-store,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-main";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-util
+    nix-store
+    openssl
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-c/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-c/package.nix
new file mode 100644
index 000000000000..fde17c78e017
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-c/package.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-util-c,
+  nix-store,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-store-c";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+    (fileset.fileFilter (file: file.hasExt "h") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-util-c
+    nix-store
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-test-support/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-test-support/package.nix
new file mode 100644
index 000000000000..ccac25ee16a2
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-test-support/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-util-test-support,
+  nix-store,
+  nix-store-c,
+
+  rapidcheck,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-store-test-support";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-util-test-support
+    nix-store
+    nix-store-c
+    rapidcheck
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-tests/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-tests/package.nix
new file mode 100644
index 000000000000..b39ee7fa73c0
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libstore-tests/package.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildPackages,
+  stdenv,
+  mkMesonExecutable,
+
+  nix-store,
+  nix-store-c,
+  nix-store-test-support,
+  sqlite,
+
+  rapidcheck,
+  gtest,
+  runCommand,
+
+  # Configuration Options
+
+  version,
+  filesetToSource,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonExecutable (finalAttrs: {
+  pname = "nix-store-tests";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  # Hack for sake of the dev shell
+  passthru.externalBuildInputs = [
+    sqlite
+    rapidcheck
+    gtest
+  ];
+
+  buildInputs = finalAttrs.passthru.externalBuildInputs ++ [
+    nix-store
+    nix-store-c
+    nix-store-test-support
+  ];
+
+  mesonFlags = [
+  ];
+
+  passthru = {
+    tests = {
+      run =
+        let
+          # Some data is shared with the functional tests: they create it,
+          # we consume it.
+          data = filesetToSource {
+            root = ../..;
+            fileset = lib.fileset.unions [
+              ./data
+              ../../tests/functional/derivation
+            ];
+          };
+        in
+        runCommand "${finalAttrs.pname}-run"
+          {
+            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
+          }
+          (
+            lib.optionalString stdenv.hostPlatform.isWindows ''
+              export HOME="$PWD/home-dir"
+              mkdir -p "$HOME"
+            ''
+            + ''
+              export _NIX_TEST_UNIT_DATA=${data + "/src/libstore-tests/data"}
+              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
+              touch $out
+            ''
+          );
+    };
+  };
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libstore/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libstore/package.nix
new file mode 100644
index 000000000000..31867d331b92
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libstore/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  mkMesonLibrary,
+
+  unixtools,
+  darwin,
+
+  nix-util,
+  boost,
+  curl,
+  aws-sdk-cpp,
+  libseccomp,
+  nlohmann_json,
+  sqlite,
+
+  busybox-sandbox-shell ? null,
+
+  # Configuration Options
+
+  version,
+
+  embeddedSandboxShell ? stdenv.hostPlatform.isStatic,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-store";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    ./meson.options
+    ./linux/meson.build
+    ./unix/meson.build
+    ./windows/meson.build
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+    (fileset.fileFilter (file: file.hasExt "sb") ./.)
+    (fileset.fileFilter (file: file.hasExt "md") ./.)
+    (fileset.fileFilter (file: file.hasExt "sql") ./.)
+  ];
+
+  nativeBuildInputs = lib.optional embeddedSandboxShell unixtools.hexdump;
+
+  buildInputs =
+    [
+      boost
+      curl
+      sqlite
+    ]
+    ++ lib.optional stdenv.hostPlatform.isLinux libseccomp
+    # There have been issues building these dependencies
+    ++ lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.libs.sandbox
+    ++ lib.optional (
+      stdenv.hostPlatform == stdenv.buildPlatform && (stdenv.isLinux || stdenv.isDarwin)
+    ) aws-sdk-cpp;
+
+  propagatedBuildInputs = [
+    nix-util
+    nlohmann_json
+  ];
+
+  mesonFlags =
+    [
+      (lib.mesonEnable "seccomp-sandboxing" stdenv.hostPlatform.isLinux)
+      (lib.mesonBool "embedded-sandbox-shell" embeddedSandboxShell)
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      (lib.mesonOption "sandbox-shell" "${busybox-sandbox-shell}/bin/busybox")
+    ];
+
+  env = {
+    # Needed for Meson to find Boost.
+    # https://github.com/NixOS/nixpkgs/issues/86131.
+    BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
+    BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
+  };
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-c/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-c/package.nix
new file mode 100644
index 000000000000..f26f57775d4f
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-c/package.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-util,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-util-c";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+    (fileset.fileFilter (file: file.hasExt "h") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-util
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-test-support/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-test-support/package.nix
new file mode 100644
index 000000000000..fafd47c86c5e
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-test-support/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  mkMesonLibrary,
+
+  nix-util,
+  nix-util-c,
+
+  rapidcheck,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-util-test-support";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  propagatedBuildInputs = [
+    nix-util
+    nix-util-c
+    rapidcheck
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-tests/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-tests/package.nix
new file mode 100644
index 000000000000..b8d54b76c42f
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libutil-tests/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildPackages,
+  stdenv,
+  mkMesonExecutable,
+
+  nix-util,
+  nix-util-c,
+  nix-util-test-support,
+
+  rapidcheck,
+  gtest,
+  runCommand,
+
+  # Configuration Options
+
+  version,
+  resolvePath,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonExecutable (finalAttrs: {
+  pname = "nix-util-tests";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./meson.build
+    # ./meson.options
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  buildInputs = [
+    nix-util
+    nix-util-c
+    nix-util-test-support
+    rapidcheck
+    gtest
+  ];
+
+  mesonFlags = [
+  ];
+
+  passthru = {
+    tests = {
+      run =
+        runCommand "${finalAttrs.pname}-run"
+          {
+            meta.broken = !stdenv.hostPlatform.emulatorAvailable buildPackages;
+          }
+          (
+            lib.optionalString stdenv.hostPlatform.isWindows ''
+              export HOME="$PWD/home-dir"
+              mkdir -p "$HOME"
+            ''
+            + ''
+              export _NIX_TEST_UNIT_DATA=${resolvePath ./data}
+              ${stdenv.hostPlatform.emulator buildPackages} ${lib.getExe finalAttrs.finalPackage}
+              touch $out
+            ''
+          );
+    };
+  };
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+    mainProgram = finalAttrs.pname + stdenv.hostPlatform.extensions.executable;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/libutil/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/libutil/package.nix
new file mode 100644
index 000000000000..47dcb54a26f8
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/libutil/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenv,
+  mkMesonLibrary,
+
+  boost,
+  brotli,
+  libarchive,
+  libcpuid,
+  libsodium,
+  nlohmann_json,
+  openssl,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonLibrary (finalAttrs: {
+  pname = "nix-util";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions [
+    ../../nix-meson-build-support
+    ./nix-meson-build-support
+    ../../.version
+    ./.version
+    ./widecharwidth
+    ./meson.build
+    ./meson.options
+    ./linux/meson.build
+    ./unix/meson.build
+    ./windows/meson.build
+    (fileset.fileFilter (file: file.hasExt "cc") ./.)
+    (fileset.fileFilter (file: file.hasExt "hh") ./.)
+  ];
+
+  buildInputs = [
+    brotli
+    libsodium
+    openssl
+  ] ++ lib.optional stdenv.hostPlatform.isx86_64 libcpuid;
+
+  propagatedBuildInputs = [
+    boost
+    libarchive
+    nlohmann_json
+  ];
+
+  mesonFlags = [
+    (lib.mesonEnable "cpuid" stdenv.hostPlatform.isx86_64)
+  ];
+
+  env = {
+    # Needed for Meson to find Boost.
+    # https://github.com/NixOS/nixpkgs/issues/86131.
+    BOOST_INCLUDEDIR = "${lib.getDev boost}/include";
+    BOOST_LIBRARYDIR = "${lib.getLib boost}/lib";
+  };
+
+  meta = {
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/nix/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/nix/package.nix
new file mode 100644
index 000000000000..40a280437850
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/nix/package.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  mkMesonExecutable,
+
+  nix-store,
+  nix-expr,
+  nix-main,
+  nix-cmd,
+
+  # Configuration Options
+
+  version,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonExecutable (finalAttrs: {
+  pname = "nix";
+  inherit version;
+
+  workDir = ./.;
+  fileset = fileset.unions (
+    [
+      ../../nix-meson-build-support
+      ./nix-meson-build-support
+      ../../.version
+      ./.version
+      ./meson.build
+      ./meson.options
+
+      # Symbolic links to other dirs
+      ## exes
+      ./build-remote
+      ./doc
+      ./nix-build
+      ./nix-channel
+      ./nix-collect-garbage
+      ./nix-copy-closure
+      ./nix-env
+      ./nix-instantiate
+      ./nix-store
+      ## dirs
+      ./scripts
+      ../../scripts
+      ./misc
+      ../../misc
+
+      # Doc nix files for --help
+      ../../doc/manual/generate-manpage.nix
+      ../../doc/manual/utils.nix
+      ../../doc/manual/generate-settings.nix
+      ../../doc/manual/generate-store-info.nix
+
+      # Other files to be included as string literals
+      ../nix-channel/unpack-channel.nix
+      ../nix-env/buildenv.nix
+      ./get-env.sh
+      ./help-stores.md
+      ../../doc/manual/source/store/types/index.md.in
+      ./profiles.md
+      ../../doc/manual/source/command-ref/files/profiles.md
+
+      # Files
+    ]
+    ++
+      lib.concatMap
+        (dir: [
+          (fileset.fileFilter (file: file.hasExt "cc") dir)
+          (fileset.fileFilter (file: file.hasExt "hh") dir)
+          (fileset.fileFilter (file: file.hasExt "md") dir)
+        ])
+        [
+          ./.
+          ../build-remote
+          ../nix-build
+          ../nix-channel
+          ../nix-collect-garbage
+          ../nix-copy-closure
+          ../nix-env
+          ../nix-instantiate
+          ../nix-store
+        ]
+  );
+
+  buildInputs = [
+    nix-store
+    nix-expr
+    nix-main
+    nix-cmd
+  ];
+
+  mesonFlags = [
+  ];
+
+  meta = {
+    mainProgram = "nix";
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
+  };
+
+})
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/src/perl/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/src/perl/package.nix
new file mode 100644
index 000000000000..d95d13aa9213
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/src/perl/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenv,
+  mkMesonDerivation,
+  pkg-config,
+  perl,
+  perlPackages,
+  nix-store,
+  version,
+  curl,
+  bzip2,
+  libsodium,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+perl.pkgs.toPerlModule (
+  mkMesonDerivation (finalAttrs: {
+    pname = "nix-perl";
+    inherit version;
+
+    workDir = ./.;
+    fileset = fileset.unions (
+      [
+        ./.version
+        ../../.version
+        ./MANIFEST
+        ./lib
+        ./meson.build
+        ./meson.options
+      ]
+      ++ lib.optionals finalAttrs.doCheck [
+        ./.yath.rc.in
+        ./t
+      ]
+    );
+
+    nativeBuildInputs = [
+      pkg-config
+      perl
+      curl
+    ];
+
+    buildInputs = [
+      nix-store
+    ] ++ finalAttrs.passthru.externalBuildInputs;
+
+    # Hack for sake of the dev shell
+    passthru.externalBuildInputs = [
+      bzip2
+      libsodium
+    ];
+
+    # `perlPackages.Test2Harness` is marked broken for Darwin
+    doCheck = !stdenv.isDarwin;
+
+    nativeCheckInputs = [
+      perlPackages.Test2Harness
+    ];
+
+    preConfigure =
+      # "Inline" .version so its not a symlink, and includes the suffix
+      ''
+        chmod u+w .version
+        echo ${finalAttrs.version} > .version
+      '';
+
+    mesonFlags = [
+      (lib.mesonOption "dbi_path" "${perlPackages.DBI}/${perl.libPrefix}")
+      (lib.mesonOption "dbd_sqlite_path" "${perlPackages.DBDSQLite}/${perl.libPrefix}")
+      (lib.mesonEnable "tests" finalAttrs.doCheck)
+    ];
+
+    mesonCheckFlags = [
+      "--print-errorlogs"
+    ];
+
+    strictDeps = false;
+  })
+)
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/tests/functional/package.nix b/pkgs/tools/package-management/nix/vendor/2_26/tests/functional/package.nix
new file mode 100644
index 000000000000..c479d6ca38d3
--- /dev/null
+++ b/pkgs/tools/package-management/nix/vendor/2_26/tests/functional/package.nix
@@ -0,0 +1,105 @@
+{
+  lib,
+  stdenv,
+  mkMesonDerivation,
+
+  meson,
+  ninja,
+  pkg-config,
+
+  jq,
+  git,
+  mercurial,
+  util-linux,
+
+  nix-store,
+  nix-expr,
+  nix-cli,
+
+  busybox-sandbox-shell ? null,
+
+  # Configuration Options
+
+  pname ? "nix-functional-tests",
+  version,
+
+  # For running the functional tests against a different pre-built Nix.
+  test-daemon ? null,
+}:
+
+let
+  inherit (lib) fileset;
+in
+
+mkMesonDerivation (
+  finalAttrs:
+  {
+    inherit pname version;
+
+    workDir = ./.;
+    fileset = fileset.unions [
+      ../../scripts/nix-profile.sh.in
+      ../../.version
+      ../../tests/functional
+      ./.
+    ];
+
+    # Hack for sake of the dev shell
+    passthru.externalNativeBuildInputs =
+      [
+        meson
+        ninja
+        pkg-config
+
+        jq
+        git
+        mercurial
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isLinux [
+        # For various sandboxing tests that needs a statically-linked shell,
+        # etc.
+        busybox-sandbox-shell
+        # For Overlay FS tests need `mount`, `umount`, and `unshare`.
+        # For `script` command (ensuring a TTY)
+        # TODO use `unixtools` to be precise over which executables instead?
+        util-linux
+      ];
+
+    nativeBuildInputs = finalAttrs.passthru.externalNativeBuildInputs ++ [
+      nix-cli
+    ];
+
+    buildInputs = [
+      nix-store
+      nix-expr
+    ];
+
+    preConfigure =
+      # TEMP hack for Meson before make is gone, where
+      # `src/nix-functional-tests` is during the transition a symlink and
+      # not the actual directory directory.
+      ''
+        cd $(readlink -e $PWD)
+        echo $PWD | grep tests/functional
+      '';
+
+    mesonCheckFlags = [
+      "--print-errorlogs"
+    ];
+
+    doCheck = true;
+
+    installPhase = ''
+      mkdir $out
+    '';
+
+    meta = {
+      platforms = lib.platforms.unix;
+    };
+
+  }
+  // lib.optionalAttrs (test-daemon != null) {
+    NIX_DAEMON_PACKAGE = test-daemon;
+    _NIX_TEST_CLIENT_VERSION = nix-cli.version;
+  }
+)
