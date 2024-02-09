From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waf: remove vrthra from maintainers
Date: Fri, 09 Feb 2024 01:07:30 +0000
Message-ID: <287346.patch.907238ae5178@nixpkgs.nixlore.dev>
In-Reply-To: <287346@nixpkgs.nixlore.dev>
References: <287346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287346/commits/907238ae517879c7eade60cc3fb5824b088b643b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, migrate it to by-name hierarchy.
---
 pkgs/by-name/wa/waf/hook.nix                  | 24 +++++
 pkgs/by-name/wa/waf/package.nix               | 80 ++++++++++++++++
 pkgs/by-name/wa/waf/setup-hook.sh             | 94 +++++++++++++++++++
 .../tools/build-managers/waf/default.nix      | 80 ----------------
 .../tools/build-managers/waf/hook.nix         | 24 -----
 .../tools/build-managers/waf/setup-hook.sh    | 94 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 7 files changed, 198 insertions(+), 199 deletions(-)
 create mode 100644 pkgs/by-name/wa/waf/hook.nix
 create mode 100644 pkgs/by-name/wa/waf/package.nix
 create mode 100644 pkgs/by-name/wa/waf/setup-hook.sh
 delete mode 100644 pkgs/development/tools/build-managers/waf/default.nix
 delete mode 100644 pkgs/development/tools/build-managers/waf/hook.nix
 delete mode 100644 pkgs/development/tools/build-managers/waf/setup-hook.sh

diff --git a/pkgs/by-name/wa/waf/hook.nix b/pkgs/by-name/wa/waf/hook.nix
new file mode 100644
index 000000000000..ac497d227831
--- /dev/null
+++ b/pkgs/by-name/wa/waf/hook.nix
@@ -0,0 +1,24 @@
+{ lib
+, stdenv
+, pkgs
+, makeSetupHook
+, waf
+}:
+
+makeSetupHook {
+  name = "waf-setup-hook";
+
+  substitutions = {
+    # Sometimes the upstream provides its own waf file; in order to honor it,
+    # waf is not inserted into propagatedBuildInputs, rather it is inserted
+    # directly
+    inherit waf;
+    wafCrossFlags = lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system)
+      ''--cross-compile "--cross-execute=${stdenv.targetPlatform.emulator pkgs}"'';
+  };
+
+  meta = {
+    description = "A setup hook for using Waf in Nixpkgs";
+    inherit (waf.meta) maintainers platforms broken;
+  };
+} ./setup-hook.sh
diff --git a/pkgs/by-name/wa/waf/package.nix b/pkgs/by-name/wa/waf/package.nix
new file mode 100644
index 000000000000..515f3ae03421
--- /dev/null
+++ b/pkgs/by-name/wa/waf/package.nix
@@ -0,0 +1,80 @@
+{ lib
+, stdenv
+, fetchFromGitLab
+, callPackage
+, ensureNewerSourcesForZipFilesHook
+, python3
+# optional list of extra waf tools, e.g. `[ "doxygen" "pytest" ]`
+, extraTools ? []
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "waf";
+  version = "2.0.26";
+
+  src = fetchFromGitLab {
+    owner = "ita1024";
+    repo = "waf";
+    rev = "waf-${finalAttrs.version}";
+    hash = "sha256-AXDMWlwivJ0Xot6iwuIIlbV2Anz6ieghyOI9jA4yrko=";
+  };
+
+  nativeBuildInputs = [
+    ensureNewerSourcesForZipFilesHook
+    python3
+  ];
+
+  buildInputs = [
+    # waf executable uses `#!/usr/bin/env python`
+    python3
+  ];
+
+  strictDeps = true;
+
+  configurePhase = ''
+    runHook preConfigure
+
+    python waf-light configure
+
+    runHook postConfigure
+  '';
+
+  buildPhase = let
+    extraToolsList =
+      lib.optionalString (extraTools != [])
+        "--tools=\"${lib.concatStringsSep "," extraTools}\"";
+  in
+  ''
+    runHook preBuild
+
+    python waf-light build ${extraToolsList}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D waf $out/bin/waf
+
+    runHook postInstall
+  '';
+
+  passthru = {
+    inherit python3 extraTools;
+    hook = callPackage ./hook.nix {
+      waf = finalAttrs.finalPackage;
+    };
+  };
+
+  meta = {
+    homepage = "https://waf.io";
+    description = "The meta build system";
+    changelog  = "https://gitlab.com/ita1024/waf/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.bsd3;
+    mainProgram = "waf";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    inherit (python3.meta) platforms;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
+  };
+})
diff --git a/pkgs/by-name/wa/waf/setup-hook.sh b/pkgs/by-name/wa/waf/setup-hook.sh
new file mode 100644
index 000000000000..d3e2bf97e682
--- /dev/null
+++ b/pkgs/by-name/wa/waf/setup-hook.sh
@@ -0,0 +1,94 @@
+# shellcheck shell=bash disable=SC2206
+
+wafConfigurePhase() {
+    runHook preConfigure
+
+    if ! [ -f "${wafPath:=./waf}" ]; then
+        echo "copying waf to $wafPath..."
+        cp @waf@/bin/waf "$wafPath"
+    fi
+
+    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
+        local prefixFlag="${prefixKey:---prefix=}$prefix"
+    fi
+
+    if [ -n "${PKG_CONFIG}" ]; then
+      export PKGCONFIG="${PKG_CONFIG}"
+    fi
+
+    local flagsArray=(
+        $prefixFlag
+        $wafConfigureFlags "${wafConfigureFlagsArray[@]}"
+        ${wafConfigureTargets:-configure}
+    )
+
+    if [ -z "${dontAddWafCrossFlags:-}" ]; then
+        flagsArray+=(@wafCrossFlags@)
+    fi
+
+    echoCmd 'waf configure flags' "${flagsArray[@]}"
+    python "$wafPath" "${flagsArray[@]}"
+
+    if ! [[ -v enableParallelBuilding ]]; then
+        enableParallelBuilding=1
+        echo "waf: enabled parallel building"
+    fi
+
+    if ! [[ -v enableParallelInstalling ]]; then
+        enableParallelInstalling=1
+        echo "waf: enabled parallel installing"
+    fi
+
+    runHook postConfigure
+}
+
+wafBuildPhase () {
+    runHook preBuild
+
+    # set to empty if unset
+    : "${wafFlags=}"
+
+    local flagsArray=(
+      ${enableParallelBuilding:+-j ${NIX_BUILD_CORES}}
+      $wafFlags ${wafFlagsArray[@]}
+      $wafBuildFlags ${wafBuildFlagsArray[@]}
+      ${wafBuildTargets:-build}
+    )
+
+    echoCmd 'waf build flags' "${flagsArray[@]}"
+    python "$wafPath" "${flagsArray[@]}"
+
+    runHook postBuild
+}
+
+wafInstallPhase() {
+    runHook preInstall
+
+    if [ -n "$prefix" ]; then
+        mkdir -p "$prefix"
+    fi
+
+    local flagsArray=(
+        ${enableParallelInstalling:+-j ${NIX_BUILD_CORES}}
+        $wafFlags ${wafFlagsArray[@]}
+        $wafInstallFlags ${wafInstallFlagsArray[@]}
+        ${wafInstallTargets:-install}
+    )
+
+    echoCmd 'waf install flags' "${flagsArray[@]}"
+    python "$wafPath" "${flagsArray[@]}"
+
+    runHook postInstall
+}
+
+if [ -z "${dontUseWafConfigure-}" ] && [ -z "${configurePhase-}" ]; then
+    configurePhase=wafConfigurePhase
+fi
+
+if [ -z "${dontUseWafBuild-}" ] && [ -z "${buildPhase-}" ]; then
+    buildPhase=wafBuildPhase
+fi
+
+if [ -z "${dontUseWafInstall-}" ] && [ -z "${installPhase-}" ]; then
+    installPhase=wafInstallPhase
+fi
diff --git a/pkgs/development/tools/build-managers/waf/default.nix b/pkgs/development/tools/build-managers/waf/default.nix
deleted file mode 100644
index de4022ed7d70..000000000000
--- a/pkgs/development/tools/build-managers/waf/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, callPackage
-, ensureNewerSourcesForZipFilesHook
-, python3
-# optional list of extra waf tools, e.g. `[ "doxygen" "pytest" ]`
-, extraTools ? []
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "waf";
-  version = "2.0.26";
-
-  src = fetchFromGitLab {
-    owner = "ita1024";
-    repo = "waf";
-    rev = "waf-${finalAttrs.version}";
-    hash = "sha256-AXDMWlwivJ0Xot6iwuIIlbV2Anz6ieghyOI9jA4yrko=";
-  };
-
-  nativeBuildInputs = [
-    ensureNewerSourcesForZipFilesHook
-    python3
-  ];
-
-  buildInputs = [
-    # waf executable uses `#!/usr/bin/env python`
-    python3
-  ];
-
-  strictDeps = true;
-
-  configurePhase = ''
-    runHook preConfigure
-
-    python waf-light configure
-
-    runHook postConfigure
-  '';
-
-  buildPhase = let
-    extraToolsList =
-      lib.optionalString (extraTools != [])
-        "--tools=\"${lib.concatStringsSep "," extraTools}\"";
-  in
-  ''
-    runHook preBuild
-
-    python waf-light build ${extraToolsList}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D waf $out/bin/waf
-
-    runHook postInstall
-  '';
-
-  passthru = {
-    inherit python3 extraTools;
-    hook = callPackage ./hook.nix {
-      waf = finalAttrs.finalPackage;
-    };
-  };
-
-  meta = {
-    homepage = "https://waf.io";
-    description = "The meta build system";
-    changelog  = "https://gitlab.com/ita1024/waf/blob/${finalAttrs.version}/ChangeLog";
-    license = lib.licenses.bsd3;
-    mainProgram = "waf";
-    maintainers = with lib.maintainers; [ AndersonTorres vrthra ];
-    inherit (python3.meta) platforms;
-    sourceProvenance = [ lib.sourceTypes.fromSource ];
-  };
-})
diff --git a/pkgs/development/tools/build-managers/waf/hook.nix b/pkgs/development/tools/build-managers/waf/hook.nix
deleted file mode 100644
index ac497d227831..000000000000
--- a/pkgs/development/tools/build-managers/waf/hook.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib
-, stdenv
-, pkgs
-, makeSetupHook
-, waf
-}:
-
-makeSetupHook {
-  name = "waf-setup-hook";
-
-  substitutions = {
-    # Sometimes the upstream provides its own waf file; in order to honor it,
-    # waf is not inserted into propagatedBuildInputs, rather it is inserted
-    # directly
-    inherit waf;
-    wafCrossFlags = lib.optionalString (stdenv.hostPlatform.system != stdenv.targetPlatform.system)
-      ''--cross-compile "--cross-execute=${stdenv.targetPlatform.emulator pkgs}"'';
-  };
-
-  meta = {
-    description = "A setup hook for using Waf in Nixpkgs";
-    inherit (waf.meta) maintainers platforms broken;
-  };
-} ./setup-hook.sh
diff --git a/pkgs/development/tools/build-managers/waf/setup-hook.sh b/pkgs/development/tools/build-managers/waf/setup-hook.sh
deleted file mode 100644
index d3e2bf97e682..000000000000
--- a/pkgs/development/tools/build-managers/waf/setup-hook.sh
+++ /dev/null
@@ -1,94 +0,0 @@
-# shellcheck shell=bash disable=SC2206
-
-wafConfigurePhase() {
-    runHook preConfigure
-
-    if ! [ -f "${wafPath:=./waf}" ]; then
-        echo "copying waf to $wafPath..."
-        cp @waf@/bin/waf "$wafPath"
-    fi
-
-    if [ -z "${dontAddPrefix:-}" ] && [ -n "$prefix" ]; then
-        local prefixFlag="${prefixKey:---prefix=}$prefix"
-    fi
-
-    if [ -n "${PKG_CONFIG}" ]; then
-      export PKGCONFIG="${PKG_CONFIG}"
-    fi
-
-    local flagsArray=(
-        $prefixFlag
-        $wafConfigureFlags "${wafConfigureFlagsArray[@]}"
-        ${wafConfigureTargets:-configure}
-    )
-
-    if [ -z "${dontAddWafCrossFlags:-}" ]; then
-        flagsArray+=(@wafCrossFlags@)
-    fi
-
-    echoCmd 'waf configure flags' "${flagsArray[@]}"
-    python "$wafPath" "${flagsArray[@]}"
-
-    if ! [[ -v enableParallelBuilding ]]; then
-        enableParallelBuilding=1
-        echo "waf: enabled parallel building"
-    fi
-
-    if ! [[ -v enableParallelInstalling ]]; then
-        enableParallelInstalling=1
-        echo "waf: enabled parallel installing"
-    fi
-
-    runHook postConfigure
-}
-
-wafBuildPhase () {
-    runHook preBuild
-
-    # set to empty if unset
-    : "${wafFlags=}"
-
-    local flagsArray=(
-      ${enableParallelBuilding:+-j ${NIX_BUILD_CORES}}
-      $wafFlags ${wafFlagsArray[@]}
-      $wafBuildFlags ${wafBuildFlagsArray[@]}
-      ${wafBuildTargets:-build}
-    )
-
-    echoCmd 'waf build flags' "${flagsArray[@]}"
-    python "$wafPath" "${flagsArray[@]}"
-
-    runHook postBuild
-}
-
-wafInstallPhase() {
-    runHook preInstall
-
-    if [ -n "$prefix" ]; then
-        mkdir -p "$prefix"
-    fi
-
-    local flagsArray=(
-        ${enableParallelInstalling:+-j ${NIX_BUILD_CORES}}
-        $wafFlags ${wafFlagsArray[@]}
-        $wafInstallFlags ${wafInstallFlagsArray[@]}
-        ${wafInstallTargets:-install}
-    )
-
-    echoCmd 'waf install flags' "${flagsArray[@]}"
-    python "$wafPath" "${flagsArray[@]}"
-
-    runHook postInstall
-}
-
-if [ -z "${dontUseWafConfigure-}" ] && [ -z "${configurePhase-}" ]; then
-    configurePhase=wafConfigurePhase
-fi
-
-if [ -z "${dontUseWafBuild-}" ] && [ -z "${buildPhase-}" ]; then
-    buildPhase=wafBuildPhase
-fi
-
-if [ -z "${dontUseWafInstall-}" ] && [ -z "${installPhase-}" ]; then
-    installPhase=wafInstallPhase
-fi
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 51bcd351b960..1b7601893c12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14850,7 +14850,6 @@ with pkgs;
 
   volumeicon = callPackage ../tools/audio/volumeicon { };
 
-  waf = callPackage ../development/tools/build-managers/waf { };
   # An alias to work around the splicing incidents
   # Related:
   # https://github.com/NixOS/nixpkgs/issues/204303
