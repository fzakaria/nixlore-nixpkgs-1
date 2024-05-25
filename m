From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/24] hare: create unwrapped version
Date: Sat, 25 May 2024 14:05:36 +0000
Message-ID: <314607.patch.1eca819a4021@nixpkgs.nixlore.dev>
In-Reply-To: <314607@nixpkgs.nixlore.dev>
References: <314607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314607/commits/1eca819a40214e5c5c4a48e8de78850089bc486a
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similarly to gcc, hare has now two packages: `hare`, which is a wrapper
that handles everything needed to build a hare program on nixpkgs; and
`hare-unwrapped`, which is just the hare binary.
---
 pkgs/by-name/ha/hare/hare-unwrapped.nix | 177 +++++++++++++++++++
 pkgs/by-name/ha/hare/package.nix        | 222 ++++++------------------
 pkgs/by-name/ha/hare/setup-hook.sh      |  40 ++++-
 pkgs/top-level/all-packages.nix         |   4 +
 4 files changed, 266 insertions(+), 177 deletions(-)
 create mode 100644 pkgs/by-name/ha/hare/hare-unwrapped.nix

diff --git a/pkgs/by-name/ha/hare/hare-unwrapped.nix b/pkgs/by-name/ha/hare/hare-unwrapped.nix
new file mode 100644
index 000000000000..96c96126bd51
--- /dev/null
+++ b/pkgs/by-name/ha/hare/hare-unwrapped.nix
@@ -0,0 +1,177 @@
+{
+  lib,
+  stdenv,
+  fetchFromSourcehut,
+  harec,
+  gitUpdater,
+  scdoc,
+  tzdata,
+  substituteAll,
+  fetchpatch,
+  callPackage,
+  enableCrossCompilation ? (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.is64bit),
+  pkgsCross,
+  x86_64PkgsCrossToolchain ? pkgsCross.gnu64,
+  aarch64PkgsCrossToolchain ? pkgsCross.aarch64-multiplatform,
+  riscv64PkgsCrossToolchain ? pkgsCross.riscv64,
+}:
+
+# There's no support for `aarch64` or `riscv64` for freebsd nor for openbsd on nix.
+# See `lib.systems.doubles.aarch64` and `lib.systems.doubles.riscv64`.
+assert
+  let
+    inherit (stdenv.hostPlatform) isLinux is64bit;
+    inherit (lib) intersectLists platforms concatStringsSep;
+    workingPlatforms = intersectLists platforms.linux (with platforms; x86_64 ++ aarch64 ++ riscv64);
+  in
+  (enableCrossCompilation -> !(isLinux && is64bit))
+  -> builtins.throw ''
+    The cross-compilation toolchains may only be enabled on the following platforms:
+    ${concatStringsSep "\n" workingPlatforms}
+  '';
+
+let
+  inherit (harec) qbe;
+  buildArch = stdenv.buildPlatform.uname.processor;
+  arch = stdenv.hostPlatform.uname.processor;
+  platform = lib.toLower stdenv.hostPlatform.uname.system;
+  qbePlatform =
+    {
+      x86_64 = "amd64_sysv";
+      aarch64 = "arm64";
+      riscv64 = "rv64";
+    }
+    .${arch};
+  embeddedOnBinaryTools =
+    let
+      genPaths =
+        toolchain:
+        let
+          inherit (toolchain.stdenv.cc) targetPrefix;
+          inherit (toolchain.stdenv.targetPlatform.uname) processor;
+        in
+        {
+          "${processor}" = {
+            "ld" = lib.getExe' toolchain.buildPackages.binutils "${targetPrefix}ld";
+            "as" = lib.getExe' toolchain.buildPackages.binutils "${targetPrefix}as";
+            "cc" = lib.getExe' toolchain.stdenv.cc "${targetPrefix}cc";
+          };
+        };
+    in
+    builtins.foldl' (acc: elem: acc // (genPaths elem)) { } [
+      x86_64PkgsCrossToolchain
+      aarch64PkgsCrossToolchain
+      riscv64PkgsCrossToolchain
+    ];
+  crossCompMakeFlags = builtins.filter (x: !(lib.hasPrefix (lib.toUpper buildArch) x)) [
+    "RISCV64_AS=${embeddedOnBinaryTools.riscv64.as}"
+    "RISCV64_CC=${embeddedOnBinaryTools.riscv64.cc}"
+    "RISCV64_LD=${embeddedOnBinaryTools.riscv64.ld}"
+    "AARCH64_AS=${embeddedOnBinaryTools.aarch64.as}"
+    "AARCH64_CC=${embeddedOnBinaryTools.aarch64.cc}"
+    "AARCH64_LD=${embeddedOnBinaryTools.aarch64.ld}"
+    "X86_64_AS=${embeddedOnBinaryTools.x86_64.as}"
+    "X86_64_CC=${embeddedOnBinaryTools.x86_64.cc}"
+    "X86_64_LD=${embeddedOnBinaryTools.x86_64.ld}"
+  ];
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hare";
+  version = "0.24.0";
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchFromSourcehut {
+    owner = "~sircmpwn";
+    repo = "hare";
+    rev = finalAttrs.version;
+    hash = "sha256-3T+BdNj+Th8QXrcsPMWlN9GBfuMF1ulneWHpDEtyBU8=";
+  };
+
+  patches = [
+    # Replace FHS paths with nix store
+    (substituteAll {
+      src = ./001-tzdata.patch;
+      inherit tzdata;
+    })
+    # Use correct comment syntax for debug+riscv64.
+    (fetchpatch {
+      url = "https://git.sr.ht/~sircmpwn/hare/commit/80e45e4d931a6e90d999846b86471cac00d2a6d5.patch";
+      hash = "sha256-S7nXpiO0tYnKpmpj+fLkolGeHb1TrmgKlMF0+j0qLPQ=";
+    })
+    # Don't build haredoc since it uses the build `hare` bin, which breaks
+    # cross-compilation.
+    ./002-dont-build-haredoc.patch
+    # Hardcode harec and qbe.
+    (substituteAll {
+      src = ./003-hardcode-qbe-and-harec.patch;
+      harec = lib.getExe harec;
+      qbe = lib.getExe qbe;
+    })
+    # Display toolchains when using `hare version -v`.
+    (fetchpatch {
+      url = "https://git.sr.ht/~sircmpwn/hare/commit/e35f2284774436f422e06f0e8d290b173ced1677.patch";
+      hash = "sha256-A59bGO/9tOghV8/MomTxd8xRExkHVdoMom2d+HTfQGg=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    harec
+    qbe
+    scdoc
+  ];
+
+  buildInputs = [
+    harec
+    qbe
+  ];
+
+  makeFlags = [
+    "HARECACHE=.harecache"
+    "PREFIX=${builtins.placeholder "out"}"
+    "ARCH=${arch}"
+    "VERSION=${finalAttrs.version}-nixpkgs"
+    "QBEFLAGS=-t${qbePlatform}"
+    "AS=${stdenv.cc.targetPrefix}as"
+    "LD=${stdenv.cc.targetPrefix}ld"
+    "${lib.toUpper buildArch}_AS=${embeddedOnBinaryTools.${buildArch}.as}"
+    "${lib.toUpper buildArch}_CC=${embeddedOnBinaryTools.${buildArch}.cc}"
+    "${lib.toUpper buildArch}_LD=${embeddedOnBinaryTools.${buildArch}.ld}"
+    # Strip the variable of an empty $(SRCDIR)/hare/third-party, since nix does
+    # not follow the FHS.
+    "HAREPATH=$(SRCDIR)/hare/stdlib"
+  ] ++ lib.optionals enableCrossCompilation crossCompMakeFlags;
+
+  enableParallelBuilding = true;
+
+  # Append the distribution name to the version
+  env.LOCALVER = "nixpkgs";
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  postConfigure = ''
+    ln -s configs/${platform}.mk config.mk
+  '';
+
+  passthru = {
+    updateScript = gitUpdater { };
+    tests = lib.optionalAttrs enableCrossCompilation {
+      crossCompilation = callPackage ./cross-compilation-tests.nix { hare = finalAttrs.finalPackage; };
+    };
+    inherit harec qbe;
+  };
+
+  meta = {
+    homepage = "https://harelang.org/";
+    description = "Systems programming language designed to be simple, stable, and robust";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ onemoresuza ];
+    mainProgram = "hare";
+    inherit (harec.meta) platforms badPlatforms;
+  };
+})
diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index 7e1077123513..4cd4a07f879a 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -1,185 +1,65 @@
 {
-  lib,
   stdenv,
-  fetchFromSourcehut,
-  harec,
-  gitUpdater,
-  scdoc,
-  tzdata,
-  substituteAll,
-  fetchpatch,
   callPackage,
-  enableCrossCompilation ? (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.is64bit),
-  pkgsCross,
-  x86_64PkgsCrossToolchain ? pkgsCross.gnu64,
-  aarch64PkgsCrossToolchain ? pkgsCross.aarch64-multiplatform,
-  riscv64PkgsCrossToolchain ? pkgsCross.riscv64,
+  runCommand,
+  writeShellApplication,
+  lib,
+  makeWrapper,
+  substituteAll,
 }:
-
-# There's no support for `aarch64` or `riscv64` for freebsd nor for openbsd on nix.
-# See `lib.systems.doubles.aarch64` and `lib.systems.doubles.riscv64`.
-assert
-  let
-    inherit (stdenv.hostPlatform) isLinux is64bit;
-    inherit (lib) intersectLists platforms concatStringsSep;
-    workingPlatforms = intersectLists platforms.linux (with platforms; x86_64 ++ aarch64 ++ riscv64);
-  in
-  (enableCrossCompilation -> !(isLinux && is64bit))
-  -> builtins.throw ''
-    The cross-compilation toolchains may only be enabled on the following platforms:
-    ${concatStringsSep "\n" workingPlatforms}
-  '';
-
 let
-  inherit (harec) qbe;
-  buildArch = stdenv.buildPlatform.uname.processor;
-  arch = stdenv.hostPlatform.uname.processor;
-  platform = lib.toLower stdenv.hostPlatform.uname.system;
-  qbePlatform =
-    {
-      x86_64 = "amd64_sysv";
-      aarch64 = "arm64";
-      riscv64 = "rv64";
-    }
-    .${arch};
-  embeddedOnBinaryTools =
-    let
-      genPaths =
-        toolchain:
-        let
-          inherit (toolchain.stdenv.cc) targetPrefix;
-          inherit (toolchain.stdenv.targetPlatform.uname) processor;
-        in
-        {
-          "${processor}" = {
-            "ld" = lib.getExe' toolchain.buildPackages.binutils "${targetPrefix}ld";
-            "as" = lib.getExe' toolchain.buildPackages.binutils "${targetPrefix}as";
-            "cc" = lib.getExe' toolchain.stdenv.cc "${targetPrefix}cc";
-          };
-        };
-    in
-    builtins.foldl' (acc: elem: acc // (genPaths elem)) { } [
-      x86_64PkgsCrossToolchain
-      aarch64PkgsCrossToolchain
-      riscv64PkgsCrossToolchain
-    ];
-  crossCompMakeFlags = builtins.filter (x: !(lib.hasPrefix (lib.toUpper buildArch) x)) [
-    "RISCV64_AS=${embeddedOnBinaryTools.riscv64.as}"
-    "RISCV64_CC=${embeddedOnBinaryTools.riscv64.cc}"
-    "RISCV64_LD=${embeddedOnBinaryTools.riscv64.ld}"
-    "AARCH64_AS=${embeddedOnBinaryTools.aarch64.as}"
-    "AARCH64_CC=${embeddedOnBinaryTools.aarch64.cc}"
-    "AARCH64_LD=${embeddedOnBinaryTools.aarch64.ld}"
-    "X86_64_AS=${embeddedOnBinaryTools.x86_64.as}"
-    "X86_64_CC=${embeddedOnBinaryTools.x86_64.cc}"
-    "X86_64_LD=${embeddedOnBinaryTools.x86_64.ld}"
-  ];
+  arch = stdenv.targetPlatform.uname.processor;
+  hare = callPackage ./hare-unwrapped.nix { };
+  wrapperScript = writeShellApplication {
+    # `name` must be `hare`, since this scripts replaces the hare binary.
+    name = "hare";
+    excludeShellChecks = [ "SC2086" ];
+    runtimeInputs = [ hare ];
+    # ''${1:+"$1"} is used on the default case to keep the same behavior as
+    # the hare binary: If "$cmd" is passed directly and it's empty, the hare
+    # binary will treat it as an unrecognized command.
+    text = ''
+      case "''${1-}" in
+      build|test|run) exec hare "$1" ''${NIX_HAREFLAGS-} "''${@:2}" ;;
+      *) exec hare ''${1:+"$1"} "$@" ;;
+      esac
+    '';
+  };
+  hareWrapped = runCommand "hare-wrapped" { nativeBuildInputs = [ makeWrapper ]; } ''
+    mkdir -p $out/bin
+    install -m0755 ${lib.getExe wrapperScript} $out/bin
+    makeWrapper ${lib.getExe hare} $out/bin/hare-native \
+      --inherit-argv0 \
+      --unset AS \
+      --unset LD \
+      --unset CC
+  '';
+  setupHook = substituteAll {
+    src = ./setup-hook.sh;
+    hare_unconditional_flags = "-q -a${arch}";
+    hare_stdlib = "${hare}/src/hare/stdlib";
+  };
 in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "hare";
-  version = "0.24.0";
-
-  outputs = [
-    "out"
-    "man"
-  ];
+stdenv.mkDerivation {
+  inherit (hare) pname version;
 
-  src = fetchFromSourcehut {
-    owner = "~sircmpwn";
-    repo = "hare";
-    rev = finalAttrs.version;
-    hash = "sha256-3T+BdNj+Th8QXrcsPMWlN9GBfuMF1ulneWHpDEtyBU8=";
+  propagatedBuildInputs = builtins.attrValues {
+    inherit (hare) harec qbe;
+    inherit hareWrapped;
   };
 
-  patches = [
-    # Replace FHS paths with nix store
-    (substituteAll {
-      src = ./001-tzdata.patch;
-      inherit tzdata;
-    })
-    # Use correct comment syntax for debug+riscv64.
-    (fetchpatch {
-      url = "https://git.sr.ht/~sircmpwn/hare/commit/80e45e4d931a6e90d999846b86471cac00d2a6d5.patch";
-      hash = "sha256-S7nXpiO0tYnKpmpj+fLkolGeHb1TrmgKlMF0+j0qLPQ=";
-    })
-    # Don't build haredoc since it uses the build `hare` bin, which breaks
-    # cross-compilation.
-    ./002-dont-build-haredoc.patch
-    # Hardcode harec and qbe.
-    (substituteAll {
-      src = ./003-hardcode-qbe-and-harec.patch;
-      harec = lib.getExe harec;
-      qbe = lib.getExe qbe;
-    })
-    # Display toolchains when using `hare version -v`.
-    (fetchpatch {
-      url = "https://git.sr.ht/~sircmpwn/hare/commit/e35f2284774436f422e06f0e8d290b173ced1677.patch";
-      hash = "sha256-A59bGO/9tOghV8/MomTxd8xRExkHVdoMom2d+HTfQGg=";
-    })
-  ];
+  dontUnpack = true;
+  dontPatch = true;
+  dontConfigure = true;
+  dontBuild = true;
+  dontInstall = true;
 
-  nativeBuildInputs = [
-    harec
-    qbe
-    scdoc
-  ];
-
-  # Needed for build frameworks like `haredo`, which set the HAREC and QBE env vars to `harec` and
-  # `qbe` respectively.
-  propagatedBuildInputs = [
-    harec
-    qbe
-  ];
-
-  buildInputs = [
-    harec
-    qbe
-  ];
-
-  makeFlags = [
-    "HARECACHE=.harecache"
-    "PREFIX=${builtins.placeholder "out"}"
-    "ARCH=${arch}"
-    "VERSION=${finalAttrs.version}-nixpkgs"
-    "QBEFLAGS=-t${qbePlatform}"
-    "AS=${stdenv.cc.targetPrefix}as"
-    "LD=${stdenv.cc.targetPrefix}ld"
-    "${lib.toUpper buildArch}_AS=${embeddedOnBinaryTools.${buildArch}.as}"
-    "${lib.toUpper buildArch}_CC=${embeddedOnBinaryTools.${buildArch}.cc}"
-    "${lib.toUpper buildArch}_LD=${embeddedOnBinaryTools.${buildArch}.ld}"
-    # Strip the variable of an empty $(SRCDIR)/hare/third-party, since nix does
-    # not follow the FHS.
-    "HAREPATH=$(SRCDIR)/hare/stdlib"
-  ] ++ lib.optionals enableCrossCompilation crossCompMakeFlags;
-
-  enableParallelBuilding = true;
-
-  # Append the distribution name to the version
-  env.LOCALVER = "nixpkgs";
-
-  strictDeps = true;
-
-  doCheck = true;
-
-  postConfigure = ''
-    ln -s configs/${platform}.mk config.mk
-  '';
-
-  setupHook = ./setup-hook.sh;
+  inherit setupHook;
 
+  # Needed for haredoc.
   passthru = {
-    updateScript = gitUpdater { };
-    tests = lib.optionalAttrs enableCrossCompilation {
-      crossCompilation = callPackage ./cross-compilation-tests.nix { hare = finalAttrs.finalPackage; };
-    };
+    inherit (hare) src;
   };
 
-  meta = {
-    homepage = "https://harelang.org/";
-    description = "Systems programming language designed to be simple, stable, and robust";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ onemoresuza ];
-    mainProgram = "hare";
-    inherit (harec.meta) platforms badPlatforms;
-  };
-})
+  inherit (hare) meta;
+}
diff --git a/pkgs/by-name/ha/hare/setup-hook.sh b/pkgs/by-name/ha/hare/setup-hook.sh
index d2d2c34354d6..1b23fd70afe7 100644
--- a/pkgs/by-name/ha/hare/setup-hook.sh
+++ b/pkgs/by-name/ha/hare/setup-hook.sh
@@ -1,9 +1,37 @@
-addHarepath () {
-    for haredir in third-party stdlib; do
-        if [[ -d "$1/src/hare/$haredir" ]]; then
-            addToSearchPath HAREPATH "$1/src/hare/$haredir"
-        fi
-    done
+# shellcheck disable=SC2016,SC2034,SC2154
+addHarepath() {
+    local -r thirdparty="${1-}/src/hare/third-party"
+    if [[ -d "$thirdparty" ]]; then
+        addToSearchPath HAREPATH "$thirdparty"
+    fi
 }
 
+# Hare's stdlib should come after its third party libs, since the latter may
+# expand or shadow the former.
+readonly hareSetStdlibPhase='
+addToSearchPath HAREPATH "@hare_stdlib@"
+'
+readonly hareInfoPhase='
+echoCmd "HARECACHE" "$HARECACHE"
+echoCmd "HAREPATH" "$HAREPATH"
+echoCmd "hareBuildType" "${hareBuildType:-"release"}"
+echoCmd "NIX_HAREFLAGS" "$NIX_HAREFLAGS"
+echoCmd "hare" "$(command -v hare)"
+echoCmd "hare-native" "$(command -v hare-native)"
+'
+prePhases+=("hareSetStdlibPhase" "hareInfoPhase")
+
+NIX_HAREFLAGS="@hare_unconditional_flags@"
+case "${hareBuildType:-"release"}" in
+"release") export NIX_HAREFLAGS="$NIX_HAREFLAGS -R" ;;
+"debug") export NIX_HAREFLAGS ;;
+*)
+    printf -- 'Invalid hareBuildType "%s"\n' "${hareBuildType-}" 1>&2
+    exit 1
+    ;;
+esac
+
+HARECACHE="$(mktemp -d)"
+export HARECACHE
+
 addEnvHooks "$hostOffset" addHarepath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7444e309a67..539259766911 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -25214,6 +25214,10 @@ with pkgs;
 
   leaps = callPackage ../development/tools/leaps { };
 
+  ### DEVELOPMENT / HARE
+
+  hare-unwrapped = callPackage ../by-name/ha/hare/hare-unwrapped.nix { };
+
   ### DEVELOPMENT / JAVA MODULES
 
   javaPackages = recurseIntoAttrs (callPackage ./java-packages.nix { });
