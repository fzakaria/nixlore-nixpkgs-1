From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] build-support/php: implement v2
Date: Tue, 30 Apr 2024 17:45:50 +0000
Message-ID: <308059.patch.65c0e4ebf690@nixpkgs.nixlore.dev>
In-Reply-To: <308059@nixpkgs.nixlore.dev>
References: <308059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308059/commits/65c0e4ebf6907c7382b60d087a69805b139193f4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/php/builders/default.nix   |   6 +
 .../builders/v2/build-composer-project.nix    |  10 +-
 .../builders/v2/build-composer-repository.nix | 118 ------------------
 .../php/builders/v2/build-composer-vendor.nix | 103 +++++++++++++++
 .../v2/hooks/composer-install-hook.sh         |  55 ++------
 .../v2/hooks/composer-repository-hook.sh      |  91 --------------
 .../builders/v2/hooks/composer-vendor-hook.sh |  91 ++++++++++++++
 .../php/builders/v2/hooks/default.nix         |   6 +-
 .../builders/v2/hooks/php-script-utils.bash   |   2 -
 pkgs/development/interpreters/php/generic.nix |   2 +-
 pkgs/top-level/php-packages.nix               |   5 +
 11 files changed, 224 insertions(+), 265 deletions(-)
 delete mode 100644 pkgs/build-support/php/builders/v2/build-composer-repository.nix
 create mode 100644 pkgs/build-support/php/builders/v2/build-composer-vendor.nix
 delete mode 100644 pkgs/build-support/php/builders/v2/hooks/composer-repository-hook.sh
 create mode 100644 pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh

diff --git a/pkgs/build-support/php/builders/default.nix b/pkgs/build-support/php/builders/default.nix
index ea9bb3350435..d8d60ad6da1e 100644
--- a/pkgs/build-support/php/builders/default.nix
+++ b/pkgs/build-support/php/builders/default.nix
@@ -6,4 +6,10 @@
     mkComposerRepository = callPackage ./v1/build-composer-repository.nix { };
     composerHooks = callPackages ./v1/hooks { };
   };
+
+  v2 = {
+    buildComposerProject = callPackage ./v2/build-composer-project.nix { };
+    mkComposerVendor = callPackage ./v2/build-composer-vendor.nix { };
+    composerHooks = callPackages ./v2/hooks { };
+  };
 }
diff --git a/pkgs/build-support/php/builders/v2/build-composer-project.nix b/pkgs/build-support/php/builders/v2/build-composer-project.nix
index 698391ad1603..6013225e7c59 100644
--- a/pkgs/build-support/php/builders/v2/build-composer-project.nix
+++ b/pkgs/build-support/php/builders/v2/build-composer-project.nix
@@ -11,7 +11,7 @@ let
 
     let
       phpDrv = finalAttrs.php or php;
-      composer = finalAttrs.composer or phpDrv.packages.composer-local-repo-plugin;
+      composer = finalAttrs.composer or phpDrv.packages.composer;
     in
     {
       composerLock = previousAttrs.composerLock or null;
@@ -23,7 +23,7 @@ let
       nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
         composer
         phpDrv
-        phpDrv.composerHooks.composerInstallHook
+        phpDrv.composerHooks2.composerInstallHook
       ];
 
       buildInputs = (previousAttrs.buildInputs or [ ]) ++ [ phpDrv ];
@@ -69,8 +69,8 @@ let
           runHook postInstallCheck
         '';
 
-      composerRepository =
-        previousAttrs.composerRepository or (phpDrv.mkComposerRepository {
+      composerVendor =
+        previousAttrs.composerVendor or (phpDrv.mkComposerVendor {
           inherit composer;
           inherit (finalAttrs)
             patches
@@ -91,7 +91,7 @@ let
       passthru = previousAttrs.passthru or { } // {
         updateScript =
           previousAttrs.passthru.updateScript
-            or (if finalAttrs.composerRepository.composerLock == null then nix-update-script { } else null);
+            or (if finalAttrs.composerVendor.composerLock == null then nix-update-script { } else null);
       };
 
       env = {
diff --git a/pkgs/build-support/php/builders/v2/build-composer-repository.nix b/pkgs/build-support/php/builders/v2/build-composer-repository.nix
deleted file mode 100644
index 037d8bdeb3eb..000000000000
--- a/pkgs/build-support/php/builders/v2/build-composer-repository.nix
+++ /dev/null
@@ -1,118 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  php,
-}:
-
-let
-  mkComposerRepositoryOverride =
-    /*
-      We cannot destruct finalAttrs since the attrset below is used to construct it
-      and Nix currently does not support lazy attribute names.
-      {
-      php ? null,
-      composer ? null,
-      composerLock ? "composer.lock",
-      src,
-      vendorHash,
-      ...
-      }@finalAttrs:
-    */
-    finalAttrs: previousAttrs:
-
-    let
-      phpDrv = finalAttrs.php or php;
-      composer = finalAttrs.composer or phpDrv.packages.composer-local-repo-plugin;
-    in
-    assert (lib.assertMsg (previousAttrs ? src) "mkComposerRepository expects src argument.");
-    assert (
-      lib.assertMsg (previousAttrs ? vendorHash) "mkComposerRepository expects vendorHash argument."
-    );
-    assert (lib.assertMsg (previousAttrs ? version) "mkComposerRepository expects version argument.");
-    assert (lib.assertMsg (previousAttrs ? pname) "mkComposerRepository expects pname argument.");
-    assert (
-      lib.assertMsg (previousAttrs ? composerNoDev) "mkComposerRepository expects composerNoDev argument."
-    );
-    assert (
-      lib.assertMsg (
-        previousAttrs ? composerNoPlugins
-      ) "mkComposerRepository expects composerNoPlugins argument."
-    );
-    assert (
-      lib.assertMsg (
-        previousAttrs ? composerNoScripts
-      ) "mkComposerRepository expects composerNoScripts argument."
-    );
-    {
-      composerNoDev = previousAttrs.composerNoDev or true;
-      composerNoPlugins = previousAttrs.composerNoPlugins or true;
-      composerNoScripts = previousAttrs.composerNoScripts or true;
-      composerStrictValidation = previousAttrs.composerStrictValidation or true;
-
-      name = "${previousAttrs.pname}-${previousAttrs.version}-composer-repository";
-
-      # See https://github.com/NixOS/nix/issues/6660
-      dontPatchShebangs = previousAttrs.dontPatchShebangs or true;
-
-      nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
-        composer
-        phpDrv
-        phpDrv.composerHooks.composerRepositoryHook
-      ];
-
-      buildInputs = previousAttrs.buildInputs or [ ];
-
-      strictDeps = previousAttrs.strictDeps or true;
-
-      # Should we keep these empty phases?
-      configurePhase =
-        previousAttrs.configurePhase or ''
-          runHook preConfigure
-
-          runHook postConfigure
-        '';
-
-      buildPhase =
-        previousAttrs.buildPhase or ''
-          runHook preBuild
-
-          runHook postBuild
-        '';
-
-      doCheck = previousAttrs.doCheck or true;
-      checkPhase =
-        previousAttrs.checkPhase or ''
-          runHook preCheck
-
-          runHook postCheck
-        '';
-
-      installPhase =
-        previousAttrs.installPhase or ''
-          runHook preInstall
-
-          runHook postInstall
-        '';
-
-      doInstallCheck = previousAttrs.doInstallCheck or false;
-      installCheckPhase =
-        previousAttrs.installCheckPhase or ''
-          runHook preInstallCheck
-
-          runHook postInstallCheck
-        '';
-
-      env = {
-        COMPOSER_CACHE_DIR = "/dev/null";
-        COMPOSER_MIRROR_PATH_REPOS = "1";
-        COMPOSER_HTACCESS_PROTECT = "0";
-        COMPOSER_DISABLE_NETWORK = "0";
-      };
-
-      outputHashMode = "recursive";
-      outputHashAlgo =
-        if (finalAttrs ? vendorHash && finalAttrs.vendorHash != "") then null else "sha256";
-      outputHash = finalAttrs.vendorHash or "";
-    };
-in
-args: (stdenvNoCC.mkDerivation args).overrideAttrs mkComposerRepositoryOverride
diff --git a/pkgs/build-support/php/builders/v2/build-composer-vendor.nix b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
new file mode 100644
index 000000000000..b68e16e6cc1a
--- /dev/null
+++ b/pkgs/build-support/php/builders/v2/build-composer-vendor.nix
@@ -0,0 +1,103 @@
+{
+  stdenvNoCC,
+  lib,
+  php,
+}:
+
+let
+  mkComposerVendorOverride =
+    /*
+      We cannot destruct finalAttrs since the attrset below is used to construct it
+      and Nix currently does not support lazy attribute names.
+      {
+      php ? null,
+      composer ? null,
+      composerLock ? "composer.lock",
+      src,
+      vendorHash,
+      ...
+      }@finalAttrs:
+    */
+    finalAttrs: previousAttrs:
+
+    let
+      phpDrv = finalAttrs.php or php;
+      composer = finalAttrs.composer or phpDrv.packages.composer;
+    in
+    assert (lib.assertMsg (previousAttrs ? src) "mkComposerVendor expects src argument.");
+    assert (lib.assertMsg (previousAttrs ? vendorHash) "mkComposerVendor expects vendorHash argument.");
+    assert (lib.assertMsg (previousAttrs ? version) "mkComposerVendor expects version argument.");
+    assert (lib.assertMsg (previousAttrs ? pname) "mkComposerVendor expects pname argument.");
+    {
+      composerNoDev = previousAttrs.composerNoDev or true;
+      composerNoPlugins = previousAttrs.composerNoPlugins or true;
+      composerNoScripts = previousAttrs.composerNoScripts or true;
+      composerStrictValidation = previousAttrs.composerStrictValidation or true;
+
+      name = "${previousAttrs.pname}-${previousAttrs.version}-composer-repository";
+
+      # See https://github.com/NixOS/nix/issues/6660
+      dontPatchShebangs = previousAttrs.dontPatchShebangs or true;
+
+      nativeBuildInputs = (previousAttrs.nativeBuildInputs or [ ]) ++ [
+        composer
+        phpDrv
+        phpDrv.composerHooks2.composerVendorHook
+      ];
+
+      buildInputs = previousAttrs.buildInputs or [ ];
+
+      strictDeps = previousAttrs.strictDeps or true;
+
+      # Should we keep these empty phases?
+      configurePhase =
+        previousAttrs.configurePhase or ''
+          runHook preConfigure
+
+          runHook postConfigure
+        '';
+
+      buildPhase =
+        previousAttrs.buildPhase or ''
+          runHook preBuild
+
+          runHook postBuild
+        '';
+
+      doCheck = previousAttrs.doCheck or true;
+      checkPhase =
+        previousAttrs.checkPhase or ''
+          runHook preCheck
+
+          runHook postCheck
+        '';
+
+      installPhase =
+        previousAttrs.installPhase or ''
+          runHook preInstall
+
+          runHook postInstall
+        '';
+
+      doInstallCheck = previousAttrs.doInstallCheck or false;
+      installCheckPhase =
+        previousAttrs.installCheckPhase or ''
+          runHook preInstallCheck
+
+          runHook postInstallCheck
+        '';
+
+      env = {
+        COMPOSER_CACHE_DIR = "/dev/null";
+        COMPOSER_MIRROR_PATH_REPOS = "1";
+        COMPOSER_HTACCESS_PROTECT = "0";
+        COMPOSER_DISABLE_NETWORK = "0";
+      };
+
+      outputHashMode = "recursive";
+      outputHashAlgo =
+        if (finalAttrs ? vendorHash && finalAttrs.vendorHash != "") then null else "sha256";
+      outputHash = finalAttrs.vendorHash or "";
+    };
+in
+args: (stdenvNoCC.mkDerivation args).overrideAttrs mkComposerVendorOverride
diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
index 44e87d06d3a5..7cc176058b50 100644
--- a/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-install-hook.sh
@@ -1,4 +1,4 @@
-declare composerRepository
+declare composerVendor
 declare version
 declare composerNoDev
 declare composerNoPlugins
@@ -14,29 +14,27 @@ source @phpScriptUtils@
 composerInstallConfigureHook() {
     echo "Executing composerInstallConfigureHook"
 
-    if [[ ! -e "${composerRepository}" ]]; then
-        echo "No local composer repository found."
+    setComposeRootVersion
+
+    if [[ ! -e "${composerVendor}" ]]; then
+        echo "No local composer vendor found."
         exit 1
     fi
 
-    if [[ -e "$composerLock" ]]; then
-        cp "$composerLock" composer.lock
-    fi
+    install -Dm644 ${composerVendor}/composer.{json,lock} .
 
     if [[ ! -f "composer.lock" ]]; then
-        setComposeRootVersion
-
         composer \
             --no-install \
             --no-interaction \
             --no-progress \
+            --optimize-autoloader \
             ${composerNoDev:+--no-dev} \
             ${composerNoPlugins:+--no-plugins} \
             ${composerNoScripts:+--no-scripts} \
             update
 
-        mkdir -p $out
-        cp composer.lock $out/
+        install -Dm644 composer.lock -t $out/
 
         echo
         echo -e "\e[31mERROR: No composer.lock found\e[0m"
@@ -54,24 +52,7 @@ composerInstallConfigureHook() {
         exit 1
     fi
 
-    echo "Validating consistency between composer.lock and ${composerRepository}/composer.lock"
-    if ! @cmp@ -s "composer.lock" "${composerRepository}/composer.lock"; then
-        echo
-        echo -e "\e[31mERROR: vendorHash is out of date\e[0m"
-        echo
-        echo -e "\e[31mcomposer.lock is not the same in $composerRepository\e[0m"
-        echo
-        echo -e "\e[31mTo fix the issue:\e[0m"
-        echo -e '\e[31m1. Set vendorHash to an empty string: `vendorHash = "";`\e[0m'
-        echo -e '\e[31m2. Build the derivation and wait for it to fail with a hash mismatch\e[0m'
-        echo -e '\e[31m3. Copy the "got: sha256-..." value back into the vendorHash field\e[0m'
-        echo -e '\e[31m   You should have: vendorHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";\e[0m'
-        echo
-
-        exit 1
-    fi
-
-    chmod +w composer.json composer.lock
+    chmod +w composer.{json,lock}
 
     echo "Finished composerInstallConfigureHook"
 }
@@ -79,12 +60,6 @@ composerInstallConfigureHook() {
 composerInstallBuildHook() {
     echo "Executing composerInstallBuildHook"
 
-    setComposeRootVersion
-
-    # Since this file cannot be generated in the composer-repository-hook.sh
-    # because the file contains hardcoded nix store paths, we generate it here.
-    composer build-local-repo-lock -m "${composerRepository}" .
-
     echo "Finished composerInstallBuildHook"
 }
 
@@ -99,17 +74,7 @@ composerInstallCheckHook() {
 composerInstallInstallHook() {
     echo "Executing composerInstallInstallHook"
 
-    setComposeRootVersion
-
-    # Finally, run `composer install` to install the dependencies and generate
-    # the autoloader.
-    composer \
-      --no-interaction \
-      --no-progress \
-      ${composerNoDev:+--no-dev} \
-      ${composerNoPlugins:+--no-plugins} \
-      ${composerNoScripts:+--no-scripts} \
-      install
+    cp -ar ${composerVendor}/* .
 
     # Copy the relevant files only in the store.
     mkdir -p "$out"/share/php/"${pname}"
diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-repository-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-repository-hook.sh
deleted file mode 100644
index ec9777541fc0..000000000000
--- a/pkgs/build-support/php/builders/v2/hooks/composer-repository-hook.sh
+++ /dev/null
@@ -1,91 +0,0 @@
-declare composerLock
-declare version
-declare composerNoDev
-declare composerNoPlugins
-declare composerNoScripts
-declare composerStrictValidation
-
-preConfigureHooks+=(composerRepositoryConfigureHook)
-preBuildHooks+=(composerRepositoryBuildHook)
-preCheckHooks+=(composerRepositoryCheckHook)
-preInstallHooks+=(composerRepositoryInstallHook)
-
-source @phpScriptUtils@
-
-composerRepositoryConfigureHook() {
-    echo "Executing composerRepositoryConfigureHook"
-
-    if [[ -e "$composerLock" ]]; then
-        cp $composerLock composer.lock
-    fi
-
-    if [[ ! -f "composer.lock" ]]; then
-        setComposeRootVersion
-
-        composer \
-            --no-install \
-            --no-interaction \
-            --no-progress \
-            ${composerNoDev:+--no-dev} \
-            ${composerNoPlugins:+--no-plugins} \
-            ${composerNoScripts:+--no-scripts} \
-            update
-
-        mkdir -p $out
-        cp composer.lock $out/
-
-        echo
-        echo -e "\e[31mERROR: No composer.lock found\e[0m"
-        echo
-        echo -e '\e[31mNo composer.lock file found, consider adding one to your repository to ensure reproducible builds.\e[0m'
-        echo -e "\e[31mIn the meantime, a composer.lock file has been generated for you in $out/composer.lock\e[0m"
-        echo
-        echo -e '\e[31mTo fix the issue:\e[0m'
-        echo -e "\e[31m1. Copy the composer.lock file from $out/composer.lock to the project's source:\e[0m"
-        echo -e "\e[31m  cp $out/composer.lock <path>\e[0m"
-        echo -e '\e[31m2. Add the composerLock attribute, pointing to the copied composer.lock file:\e[0m'
-        echo -e '\e[31m  composerLock = ./composer.lock;\e[0m'
-        echo
-
-        exit 1
-    fi
-
-    echo "Finished composerRepositoryConfigureHook"
-}
-
-composerRepositoryBuildHook() {
-    echo "Executing composerRepositoryBuildHook"
-
-    mkdir -p repository
-
-    setComposeRootVersion
-
-    # Build the local composer repository
-    # The command 'build-local-repo' is provided by the Composer plugin
-    # nix-community/composer-local-repo-plugin.
-    composer build-local-repo-lock ${composerNoDev:+--no-dev} -r repository
-
-    echo "Finished composerRepositoryBuildHook"
-}
-
-composerRepositoryCheckHook() {
-    echo "Executing composerRepositoryCheckHook"
-
-    checkComposerValidate
-
-    echo "Finished composerRepositoryCheckHook"
-}
-
-composerRepositoryInstallHook() {
-    echo "Executing composerRepositoryInstallHook"
-
-    mkdir -p $out
-
-    cp -ar repository/. $out/
-
-    # Copy the composer.lock files to the output directory, to be able to validate consistency with
-    # the src composer.lock file where this fixed-output derivation is used
-    cp composer.lock $out/
-
-    echo "Finished composerRepositoryInstallHook"
-}
diff --git a/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
new file mode 100644
index 000000000000..7a14e544ae0d
--- /dev/null
+++ b/pkgs/build-support/php/builders/v2/hooks/composer-vendor-hook.sh
@@ -0,0 +1,91 @@
+declare composerLock
+declare version
+declare composerNoDev
+declare composerNoPlugins
+declare composerNoScripts
+declare composerStrictValidation
+
+preConfigureHooks+=(composerVendorConfigureHook)
+preBuildHooks+=(composerVendorBuildHook)
+preCheckHooks+=(composerVendorCheckHook)
+preInstallHooks+=(composerVendorInstallHook)
+
+source @phpScriptUtils@
+
+composerVendorConfigureHook() {
+    echo "Executing composerVendorConfigureHook"
+
+    setComposeRootVersion
+
+    if [[ -e "$composerLock" ]]; then
+        echo -e "\e[32mUsing user provided \`composer.lock\` file from \`$composerLock\`\e[0m"
+        install -Dm644 $composerLock ./composer.lock
+    fi
+
+    if [[ ! -f "composer.lock" ]]; then
+        composer \
+            --no-install \
+            --no-interaction \
+            --no-progress \
+            --optimize-autoloader \
+            ${composerNoDev:+--no-dev} \
+            ${composerNoPlugins:+--no-plugins} \
+            ${composerNoScripts:+--no-scripts} \
+            update
+
+        install -Dm644 composer.lock -t $out/
+
+        echo
+        echo -e "\e[31mERROR: No composer.lock found\e[0m"
+        echo
+        echo -e '\e[31mNo composer.lock file found, consider adding one to your repository to ensure reproducible builds.\e[0m'
+        echo -e "\e[31mIn the meantime, a composer.lock file has been generated for you in $out/composer.lock\e[0m"
+        echo
+        echo -e '\e[31mTo fix the issue:\e[0m'
+        echo -e "\e[31m1. Copy the composer.lock file from $out/composer.lock to the project's source:\e[0m"
+        echo -e "\e[31m  cp $out/composer.lock <path>\e[0m"
+        echo -e '\e[31m2. Add the composerLock attribute, pointing to the copied composer.lock file:\e[0m'
+        echo -e '\e[31m  composerLock = ./composer.lock;\e[0m'
+        echo
+
+        exit 1
+    fi
+
+    chmod +w composer.{json,lock}
+
+    echo "Finished composerVendorConfigureHook"
+}
+
+composerVendorBuildHook() {
+    echo "Executing composerVendorBuildHook"
+
+    composer \
+        --apcu-autoloader \
+        --apcu-autoloader-prefix="$(jq -r -c 'try ."content-hash"' < composer.lock)" \
+        --no-interaction \
+        --no-progress \
+        --optimize-autoloader \
+        ${composerNoDev:+--no-dev} \
+        ${composerNoPlugins:+--no-plugins} \
+        ${composerNoScripts:+--no-scripts} \
+        install
+
+    echo "Finished composerVendorBuildHook"
+}
+
+composerVendorCheckHook() {
+    echo "Executing composerVendorCheckHook"
+
+    checkComposerValidate
+
+    echo "Finished composerVendorCheckHook"
+}
+
+composerVendorInstallHook() {
+    echo "Executing composerVendorInstallHook"
+
+    mkdir -p $out
+    cp -ar composer.{json,lock} $(composer config vendor-dir) $out/
+
+    echo "Finished composerVendorInstallHook"
+}
diff --git a/pkgs/build-support/php/builders/v2/hooks/default.nix b/pkgs/build-support/php/builders/v2/hooks/default.nix
index 4c0ba1b18801..e4d6dcd8ffc7 100644
--- a/pkgs/build-support/php/builders/v2/hooks/default.nix
+++ b/pkgs/build-support/php/builders/v2/hooks/default.nix
@@ -16,8 +16,8 @@ let
   };
 in
 {
-  composerRepositoryHook = makeSetupHook {
-    name = "composer-repository-hook.sh";
+  composerVendorHook = makeSetupHook {
+    name = "composer-vendor-hook.sh";
     propagatedBuildInputs = [
       jq
       moreutils
@@ -26,7 +26,7 @@ in
     substitutions = {
       phpScriptUtils = lib.getExe php-script-utils;
     };
-  } ./composer-repository-hook.sh;
+  } ./composer-vendor-hook.sh;
 
   composerInstallHook = makeSetupHook {
     name = "composer-install-hook.sh";
diff --git a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
index 65c0a3b410f6..3e8299bf15d3 100644
--- a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
+++ b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
@@ -14,8 +14,6 @@ setComposeRootVersion() {
 }
 
 checkComposerValidate() {
-    setComposeRootVersion
-
     if [ "1" == "${composerGlobal-}" ]; then
       global="global";
     else
diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 69716f05b6da..8146df5037a3 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -164,7 +164,7 @@ let
                 nixos = lib.recurseIntoAttrs nixosTests."php${lib.strings.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor php.version)}";
                 package = tests.php;
               };
-              inherit (php-packages) extensions buildPecl mkComposerRepository buildComposerProject buildComposerWithPlugin composerHooks mkExtension;
+              inherit (php-packages) extensions buildPecl mkComposerRepository mkComposerVendor buildComposerProject buildComposerProject2 buildComposerWithPlugin composerHooks composerHooks2 mkExtension;
               packages = php-packages.tools;
               meta = php.meta // {
                 outputsToInstall = [ "out" ];
diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 093c47147877..610b3994f1c1 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -58,6 +58,11 @@ in {
 
   inherit (builders.v1) buildComposerProject buildComposerWithPlugin composerHooks mkComposerRepository;
 
+  # Next version of the builder
+  buildComposerProject2 = builders.v2.buildComposerProject;
+  composerHooks2 = builders.v2.composerHooks;
+  mkComposerVendor = builders.v2.mkComposerVendor;
+
   # Wrap mkDerivation to prepend pname with "php-" to make names consistent
   # with how buildPecl does it and make the file easier to overview.
   mkDerivation = origArgs:
