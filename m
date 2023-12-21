From: "eymeric" <eymericdechelette@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: 3.13.8 -> 3.16.4
Date: Thu, 21 Dec 2023 16:13:19 +0000
Message-ID: <275853.patch.56a11367f72c@nixpkgs.nixlore.dev>
In-Reply-To: <275853@nixpkgs.nixlore.dev>
References: <275853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275853/commits/56a11367f72c3a89e9f07d13007c68cfcf974383
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/flutter/default.nix |  22 +++-
 .../flutter/engine-artifacts/hashes.nix       | 116 +++++++++++++++++-
 .../development/compilers/flutter/flutter.nix |   2 +
 .../flutter3/disable-auto-update.patch        |  49 --------
 .../flutter3_13/disable-auto-update.patch     |  49 ++++++++
 .../flutter3_16/disable-auto-update.patch     |  64 ++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 7 files changed, 253 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/development/compilers/flutter/patches/flutter3/disable-auto-update.patch
 create mode 100644 pkgs/development/compilers/flutter/patches/flutter3_13/disable-auto-update.patch
 create mode 100644 pkgs/development/compilers/flutter/patches/flutter3_16/disable-auto-update.patch

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index ff18036677a1..e8994c85ca35 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -70,10 +70,30 @@ let
     });
 
   flutter3Patches = getPatches ./patches/flutter3;
+  flutter3_13Patches = getPatches ./patches/flutter3_13;
+  flutter3_16Patches = getPatches ./patches/flutter3_16;
 in
 {
   inherit wrapFlutter;
   stable = mkFlutter {
+    version = "3.16.4";
+    engineVersion = "54a7145303f0dd9d0f93424a2e124eb4abef5091";
+    dartVersion = "3.2.3";
+    dartHash = {
+      x86_64-linux = "sha256-mPR7HS8GdJD37FmBPYoFPUo+jHlSVz2epzYu1dX4WmA=";
+      aarch64-linux = "sha256-2Qa+VVbV5vdcuKn75+2Xkk9vQ0ycBVv+mRjSnMJTB8o=";
+      x86_64-darwin = "sha256-KU1/2wLOIIsb6K4wFy4/4sxTc0oYVSgZWa4Mi01cr/Y=";
+      aarch64-darwin = "sha256-Y2lBBAATz46PI+bJ3LUSOLQA7LVITNAd/Ti+jz048cw=";
+    };
+    flutterHash = rec {
+      x86_64-linux = "sha256-L+PEk2VR6jDEOJpcKrjAwxKnqfu/o1fZJZAiT27L7s0=";
+      aarch64-linux = x86_64-linux;
+      x86_64-darwin = "sha256-aeuJ8vEG2kgWY1uOgd4OemJou6IlyT6Dsb82vlbgBSM=";
+      aarch64-darwin = "sha256-9VvIEC8KMOdTNkcON8SNiipUISmemCyxpkyCp+FqVNM=";
+    };
+    patches = flutter3Patches ++ flutter3_16Patches;
+  };
+  v3_13_8 = mkFlutter {
     version = "3.13.8";
     engineVersion = "767d8c75e898091b925519803830fc2721658d07";
     dartVersion = "3.1.4";
@@ -89,6 +109,6 @@ in
       x86_64-darwin = "sha256-k6KNazP/I71zG5mbx3iEtXBJ8EZi9Qq+7PgL/HAJrgE=";
       aarch64-darwin = "sha256-Duvw8EqrGb3PmBHBH/prZjyij2xJd9sLkNfPRYpC0pQ=";
     };
-    patches = flutter3Patches;
+    patches = flutter3Patches ++ flutter3_13Patches;
   };
 }
diff --git a/pkgs/development/compilers/flutter/engine-artifacts/hashes.nix b/pkgs/development/compilers/flutter/engine-artifacts/hashes.nix
index 7bfb60d7a9ac..d01ce4e5aaee 100644
--- a/pkgs/development/compilers/flutter/engine-artifacts/hashes.nix
+++ b/pkgs/development/compilers/flutter/engine-artifacts/hashes.nix
@@ -1,4 +1,119 @@
 {
+  "54a7145303f0dd9d0f93424a2e124eb4abef5091" = {
+    skyNotice = "sha256-1rkOkTJwwfFRh1r3DjylUN4mV93UGKyfbu/r5Tsdi4g=";
+    flutterNotice = "sha256-pZjblLYpD/vhC17PkRBXtqlDNRxyf92p5fKJHWhwCiA=";
+    android-arm = {
+      "artifacts.zip" = "sha256-mpMtAyKMotZz1PDXMuFkLBU7nXZZUEE+ZvJC/0HT19I=";
+    };
+    android-arm-profile = {
+      "artifacts.zip" = "sha256-CrMWldUmYk1vd4wzYhnphtAdrah4JrSdPSl53iUoJ0M=";
+      "linux-x64.zip" = "sha256-etVFjBI2Ip/Z9fSXsgIHEHZZ8ufL/l74NEOHnqy4BS4=";
+      "darwin-x64.zip" = "sha256-a/Iujytz2whX8wzZo2HANEcDEF3J5/zMy0rVFHHXQ3g=";
+    };
+    android-arm-release = {
+      "artifacts.zip" = "sha256-4+iTBR+O353sSwXU+hHbfY9sj1stjObviEHkhRyBTzg=";
+      "linux-x64.zip" = "sha256-2JbLrWZQOm+sNVmum+tbL4AUdJ4ASnKrEM1v/WtcEqA=";
+      "darwin-x64.zip" = "sha256-OVrVU7yNAxVzh6RNWJGKEqw52k1evDY6Ju+8Se2WecE=";
+    };
+    android-arm64 = {
+      "artifacts.zip" = "sha256-XnY0a+rmj1VCBOTxieRghVScAgUsXEjXqBepOEdy88s=";
+    };
+    android-arm64-profile = {
+      "artifacts.zip" = "sha256-R+tnoRAkDxo33EeT5JrdgWwXpIVSBtywn8q2MGiSTlc=";
+      "linux-x64.zip" = "sha256-FiWcnYDyEgTYT+I46M4dN7mURTb6UZP74yfVZyUfa2I=";
+      "darwin-x64.zip" = "sha256-lHNs3NFE3nRJg1ZhkTNcP+WZauVNCInfs06CK3jeG4c=";
+    };
+    android-arm64-release = {
+      "artifacts.zip" = "sha256-KgK3Wk38bZy9RxutaVuk6HwznrxS4GBjqo/g9Y6RI5E=";
+      "linux-x64.zip" = "sha256-BvI6p1SHf3ablWXefiu1Cfm3rWbghnDuBgPny5G8DWg=";
+      "darwin-x64.zip" = "sha256-51oNX2FGj06yKgW3piwtvjvl0gdyboeOaoiR/1wAY/M=";
+    };
+    android-x64 = {
+      "artifacts.zip" = "sha256-6mdJ29C67rL5y6OpHvmdPcVZzQRHzLN/0D4eld50D68=";
+    };
+    android-x64-profile = {
+      "artifacts.zip" = "sha256-aPmXIPWj81Jj+Wbw8mxYyBFaqoTaGk0HliigPOhyEEU=";
+      "linux-x64.zip" = "sha256-gJAvF4KincOHUu408GgZIkJHtPF7KaEDczIpCp+GYow=";
+      "darwin-x64.zip" = "sha256-i4XyehtqnNJYLtgwJx7Df1ZEeF4zxp0EltIQHvnv/WA=";
+    };
+    android-x64-release = {
+      "artifacts.zip" = "sha256-zWOAREw+rj6L9I+wZxRWzKr1cwivvVequUurkjTbeUc=";
+      "linux-x64.zip" = "sha256-l+xrwGVNiZAC53Tn8aIfiMZNKOMXGhIAQaelRCCodI8=";
+      "darwin-x64.zip" = "sha256-O25gxbI5+1s7bM10vnBiBb8bqppbcr5myFP2WBG9494=";
+    };
+    android-x86 = {
+      "artifacts.zip" = "sha256-SfCn92Al4O8BKbPdWp2FbaAaadOub9IrIkjDXlfEkes=";
+    };
+    android-x86-jit-release = {
+      "artifacts.zip" = "sha256-nwE1zCqO4LhEt1b3dAYBStDs6iVyDCwWWPIZ9FPetzU=";
+    };
+    darwin-arm64 = {
+      "artifacts.zip" = "sha256-kdgsj89zA17OernmXyomI2wfTSUJxb+lubr4AHXrYik=";
+      "font-subset.zip" = "sha256-NEN4x96RyRvJnQMuQjmQddIm+3aWzuIwmmg1jRmwmOA=";
+    };
+    darwin-arm64-profile = {
+      "artifacts.zip" = "sha256-Rqp5b3StavBF+pwn8MPgZgUNOYtizxp0y+jP2hlPETw=";
+    };
+    darwin-arm64-release = {
+      "artifacts.zip" = "sha256-QsnGpVlSWvP1HB66+iv1CcyuFSnTDfOIRVahwVpSReU=";
+    };
+    darwin-x64 = {
+      "FlutterEmbedder.framework.zip" = "sha256-I+HWKU3Y3ifB6lsIewKEG8MFHMTuK2fq+JofVFBnv00=";
+      "FlutterMacOS.framework.zip" = "sha256-s/593FHymgsJyjyGQiwNMC8nybdFCPg5XjV26unSMco=";
+      "artifacts.zip" = "sha256-1TjPYPGPw9AJ/mvB7dO7kfvfNgGyOe5DX8WDPC9JWS0=";
+      "font-subset.zip" = "sha256-BL7xU+pyQMW/EB05X5A3Dkrz+46v8PPUauGoO+KeyBc=";
+      "gen_snapshot.zip" = "sha256-HSRasNmoQLnhNdvtKKNeJn4x3EAvltLb0M+IzoDsWnw=";
+    };
+    darwin-x64-profile = {
+      "FlutterMacOS.framework.zip" = "sha256-kw4esoj9mubPEGE4OokP7a7QEMFzUPAmutxORJWZndM=";
+      "artifacts.zip" = "sha256-iUX2Psy8n199O/jVHEhhzuZ7RcQBTbdMKMGn5Dtc3SI=";
+      "gen_snapshot.zip" = "sha256-aj2jDnFCFcwoiAND/K1Vjec7QiUb4Bs48HYvfeHm6pE=";
+    };
+    darwin-x64-release = {
+      "FlutterMacOS.dSYM.zip" = "sha256-7OlJ3wiciY1JBpoCCQ+pKOivhIlL+M0D4Zx9p/bXUbk=";
+      "FlutterMacOS.framework.zip" = "sha256-uafJ7X//jUyLwWBD9PFyc8q7ECMH1OaQGzMk4KkvcX0=";
+      "artifacts.zip" = "sha256-hSqcnf68Hv1H8AEk8x0X7m8bSWw8GNbb6We8mgw4M18=";
+      "gen_snapshot.zip" = "sha256-y2zl/Z6hWgqQ3D4uk2CHqtrw/wjix1un+fAf53gzzA8=";
+    };
+    "flutter_patched_sdk.zip" = "sha256-SjGccH51cUF8EEmzSQRxHrgHhB27QniptNOoSB4kaLQ=";
+    "flutter_patched_sdk_product.zip" = "sha256-BBqeN34ZATXH9A56eg4xN38TfpXdUeTfh0bYkY/Pyp0=";
+    ios = {
+      "artifacts.zip" = "sha256-jLc6AlV8ZGWNgZ8Ss4NS2jp5HUH2RJLS1qpJNyqWWXM=";
+    };
+    ios-profile = {
+      "artifacts.zip" = "sha256-ENeZF3H0X+3YZMvPRFgl+CiiSiFyvgaQvBSCZphMUVY=";
+    };
+    ios-release = {
+      "Flutter.dSYM.zip" = "sha256-2Jkuo+sdTCVSspi2HVHoRG0qZ5KWumKD8WFWDiDGMNA=";
+      "artifacts.zip" = "sha256-8z+TrpqWeyzZqV3fHGmzA1dVJHq8D/ORcWZ2v+C6g8g=";
+    };
+    linux-arm64 = {
+      "artifacts.zip" = "sha256-PFs4h/jufdPedgO8szoD2uTUUvYecKJaM1Lx2UcAJIw=";
+      "font-subset.zip" = "sha256-h8jd3aGp/mdn/u2A21fqIovyNK5oGGKmVh4QCb6+xIw=";
+    };
+    linux-arm64-debug = {
+      "linux-arm64-flutter-gtk.zip" = "sha256-T8VunH262m0pyDeoEaJ1gpwqcqQurmhygO6+A9polgw=";
+    };
+    linux-arm64-profile = {
+      "linux-arm64-flutter-gtk.zip" = "sha256-jhs9XzM9trhLJ/wa/ySmQoxYiTfYpMUenI4dtwn83zE=";
+    };
+    linux-arm64-release = {
+      "linux-arm64-flutter-gtk.zip" = "sha256-KOMuSJ4LJSgMFA8HoBuzx2T+I4Xi0F0uqKGnC8SK60s=";
+    };
+    linux-x64 = {
+      "artifacts.zip" = "sha256-UtwMVBNvXZYY/v7i61FBhRSd6BlXj0mL9aMm+wcs9Sw=";
+      "font-subset.zip" = "sha256-8HXNeaOtt7Ia/Y4sr82Z6YSDKRvznAGyherT21fu8aU=";
+    };
+    linux-x64-debug = {
+      "linux-x64-flutter-gtk.zip" = "sha256-HKkRWnVhGZ1EFlhRrxxCCAH6P79iU9uIhehZLplJBEE=";
+    };
+    linux-x64-profile = {
+      "linux-x64-flutter-gtk.zip" = "sha256-ujTwiLlLGlT9OEhabYR8euFV4ZRm+TWfmuDSKLP6Kwg=";
+    };
+    linux-x64-release = {
+      "linux-x64-flutter-gtk.zip" = "sha256-7AhY2nZLK5WPoVvNZk4WHjHs7zE27/HsUD33l4UNmuY=";
+    };
+  };
   "767d8c75e898091b925519803830fc2721658d07" = {
     skyNotice = "sha256-bJMktK26wC9fVzdhLNcTHqOg5sHRZ535LB5u5dgwjlY=";
     flutterNotice = "sha256-pZjblLYpD/vhC17PkRBXtqlDNRxyf92p5fKJHWhwCiA=";
@@ -115,4 +230,3 @@
     };
   };
 }
-
diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
index da45fee420d0..e5c1ab3239cf 100644
--- a/pkgs/development/compilers/flutter/flutter.nix
+++ b/pkgs/development/compilers/flutter/flutter.nix
@@ -31,6 +31,8 @@ let
 
       postPatch = ''
         patchShebangs --build ./bin/
+        # disable the auto update
+        substituteInPlace ./bin/internal/shared.sh --replace upgrade_flutter\ 7\<\ \"\$SHARED_NAME\" " "
       '';
 
       buildPhase = ''
diff --git a/pkgs/development/compilers/flutter/patches/flutter3/disable-auto-update.patch b/pkgs/development/compilers/flutter/patches/flutter3/disable-auto-update.patch
deleted file mode 100644
index ceaf59b5f535..000000000000
--- a/pkgs/development/compilers/flutter/patches/flutter3/disable-auto-update.patch
+++ /dev/null
@@ -1,49 +0,0 @@
-diff --git a/bin/internal/shared.sh b/bin/internal/shared.sh
-index 3532c23114..25dfcae4c7 100644
---- a/bin/internal/shared.sh
-+++ b/bin/internal/shared.sh
-@@ -229,8 +229,6 @@ function shared::execute() {
-     exit 1
-   fi
- 
--  upgrade_flutter 7< "$PROG_NAME"
--
-   BIN_NAME="$(basename "$PROG_NAME")"
-   case "$BIN_NAME" in
-     flutter*)
-diff --git a/packages/flutter_tools/lib/src/cache.dart b/packages/flutter_tools/lib/src/cache.dart
-index 13efbde879..467b3a7cbf 100644
---- a/packages/flutter_tools/lib/src/cache.dart
-+++ b/packages/flutter_tools/lib/src/cache.dart
-@@ -664,6 +664,7 @@ class Cache {
- 
-   /// Update the cache to contain all `requiredArtifacts`.
-   Future<void> updateAll(Set<DevelopmentArtifact> requiredArtifacts, {bool offline = false}) async {
-+    return;
-     if (!_lockEnabled) {
-       return;
-     }
-diff --git a/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart b/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
-index 5d6d78639f..90a4dfa555 100644
---- a/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
-+++ b/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
-@@ -297,7 +297,6 @@ class FlutterCommandRunner extends CommandRunner<void> {
-           globals.flutterUsage.suppressAnalytics = true;
-         }
- 
--        globals.flutterVersion.ensureVersionFile();
-         final bool machineFlag = topLevelResults[FlutterGlobalOptions.kMachineFlag] as bool? ?? false;
-         final bool ci = await globals.botDetector.isRunningOnBot;
-         final bool redirectedCompletion = !globals.stdio.hasTerminal &&
-@@ -306,11 +305,6 @@ class FlutterCommandRunner extends CommandRunner<void> {
-         final bool versionCheckFlag = topLevelResults[FlutterGlobalOptions.kVersionCheckFlag] as bool? ?? false;
-         final bool explicitVersionCheckPassed = topLevelResults.wasParsed(FlutterGlobalOptions.kVersionCheckFlag) && versionCheckFlag;
- 
--        if (topLevelResults.command?.name != 'upgrade' &&
--            (explicitVersionCheckPassed || (versionCheckFlag && !isMachine))) {
--          await globals.flutterVersion.checkFlutterVersionFreshness();
--        }
--
-         // See if the user specified a specific device.
-         final String? specifiedDeviceId = topLevelResults[FlutterGlobalOptions.kDeviceIdOption] as String?;
-         if (specifiedDeviceId != null) {
diff --git a/pkgs/development/compilers/flutter/patches/flutter3_13/disable-auto-update.patch b/pkgs/development/compilers/flutter/patches/flutter3_13/disable-auto-update.patch
new file mode 100644
index 000000000000..ceaf59b5f535
--- /dev/null
+++ b/pkgs/development/compilers/flutter/patches/flutter3_13/disable-auto-update.patch
@@ -0,0 +1,49 @@
+diff --git a/bin/internal/shared.sh b/bin/internal/shared.sh
+index 3532c23114..25dfcae4c7 100644
+--- a/bin/internal/shared.sh
++++ b/bin/internal/shared.sh
+@@ -229,8 +229,6 @@ function shared::execute() {
+     exit 1
+   fi
+ 
+-  upgrade_flutter 7< "$PROG_NAME"
+-
+   BIN_NAME="$(basename "$PROG_NAME")"
+   case "$BIN_NAME" in
+     flutter*)
+diff --git a/packages/flutter_tools/lib/src/cache.dart b/packages/flutter_tools/lib/src/cache.dart
+index 13efbde879..467b3a7cbf 100644
+--- a/packages/flutter_tools/lib/src/cache.dart
++++ b/packages/flutter_tools/lib/src/cache.dart
+@@ -664,6 +664,7 @@ class Cache {
+ 
+   /// Update the cache to contain all `requiredArtifacts`.
+   Future<void> updateAll(Set<DevelopmentArtifact> requiredArtifacts, {bool offline = false}) async {
++    return;
+     if (!_lockEnabled) {
+       return;
+     }
+diff --git a/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart b/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
+index 5d6d78639f..90a4dfa555 100644
+--- a/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
++++ b/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
+@@ -297,7 +297,6 @@ class FlutterCommandRunner extends CommandRunner<void> {
+           globals.flutterUsage.suppressAnalytics = true;
+         }
+ 
+-        globals.flutterVersion.ensureVersionFile();
+         final bool machineFlag = topLevelResults[FlutterGlobalOptions.kMachineFlag] as bool? ?? false;
+         final bool ci = await globals.botDetector.isRunningOnBot;
+         final bool redirectedCompletion = !globals.stdio.hasTerminal &&
+@@ -306,11 +305,6 @@ class FlutterCommandRunner extends CommandRunner<void> {
+         final bool versionCheckFlag = topLevelResults[FlutterGlobalOptions.kVersionCheckFlag] as bool? ?? false;
+         final bool explicitVersionCheckPassed = topLevelResults.wasParsed(FlutterGlobalOptions.kVersionCheckFlag) && versionCheckFlag;
+ 
+-        if (topLevelResults.command?.name != 'upgrade' &&
+-            (explicitVersionCheckPassed || (versionCheckFlag && !isMachine))) {
+-          await globals.flutterVersion.checkFlutterVersionFreshness();
+-        }
+-
+         // See if the user specified a specific device.
+         final String? specifiedDeviceId = topLevelResults[FlutterGlobalOptions.kDeviceIdOption] as String?;
+         if (specifiedDeviceId != null) {
diff --git a/pkgs/development/compilers/flutter/patches/flutter3_16/disable-auto-update.patch b/pkgs/development/compilers/flutter/patches/flutter3_16/disable-auto-update.patch
new file mode 100644
index 000000000000..9f7d5bf270aa
--- /dev/null
+++ b/pkgs/development/compilers/flutter/patches/flutter3_16/disable-auto-update.patch
@@ -0,0 +1,64 @@
+diff --git a/bin/internal/shared.sh b/bin/internal/shared.sh
+index 2a47642..ee8f078 100644
+--- a/bin/internal/shared.sh
++++ b/bin/internal/shared.sh
+@@ -223,15 +223,6 @@ function shared::execute() {
+     >&2 echo "Error: Unable to find git in your PATH."
+     exit 1
+   fi
+-  # Test if the flutter directory is a git clone (otherwise git rev-parse HEAD
+-  # would fail)
+-  if [[ ! -e "$FLUTTER_ROOT/.git" ]]; then
+-    >&2 echo "Error: The Flutter directory is not a clone of the GitHub project."
+-    >&2 echo "       The flutter tool requires Git in order to operate properly;"
+-    >&2 echo "       to install Flutter, see the instructions at:"
+-    >&2 echo "       https://flutter.dev/get-started"
+-    exit 1
+-  fi
+ 
+   BIN_NAME="$(basename "$PROG_NAME")"
+ 
+@@ -251,7 +242,6 @@ function shared::execute() {
+   # and will corrupt each others' downloads.
+   #
+   # SHARED_NAME itself is prepared by the caller script.
+-  upgrade_flutter 7< "$SHARED_NAME"
+ 
+   case "$BIN_NAME" in
+     flutter*)
+diff --git a/packages/flutter_tools/lib/src/cache.dart b/packages/flutter_tools/lib/src/cache.dart
+index 13efbde879..467b3a7cbf 100644
+--- a/packages/flutter_tools/lib/src/cache.dart
++++ b/packages/flutter_tools/lib/src/cache.dart
+@@ -664,6 +664,7 @@ class Cache {
+ 
+   /// Update the cache to contain all `requiredArtifacts`.
+   Future<void> updateAll(Set<DevelopmentArtifact> requiredArtifacts, {bool offline = false}) async {
++    return;
+     if (!_lockEnabled) {
+       return;
+     }
+diff --git a/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart b/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
+index 5d6d78639f..90a4dfa555 100644
+--- a/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
++++ b/packages/flutter_tools/lib/src/runner/flutter_command_runner.dart
+@@ -297,7 +297,6 @@ class FlutterCommandRunner extends CommandRunner<void> {
+           globals.flutterUsage.suppressAnalytics = true;
+         }
+ 
+-        globals.flutterVersion.ensureVersionFile();
+         final bool machineFlag = topLevelResults[FlutterGlobalOptions.kMachineFlag] as bool? ?? false;
+         final bool ci = await globals.botDetector.isRunningOnBot;
+         final bool redirectedCompletion = !globals.stdio.hasTerminal &&
+@@ -306,11 +305,6 @@ class FlutterCommandRunner extends CommandRunner<void> {
+         final bool versionCheckFlag = topLevelResults[FlutterGlobalOptions.kVersionCheckFlag] as bool? ?? false;
+         final bool explicitVersionCheckPassed = topLevelResults.wasParsed(FlutterGlobalOptions.kVersionCheckFlag) && versionCheckFlag;
+ 
+-        if (topLevelResults.command?.name != 'upgrade' &&
+-            (explicitVersionCheckPassed || (versionCheckFlag && !isMachine))) {
+-          await globals.flutterVersion.checkFlutterVersionFreshness();
+-        }
+-
+         // See if the user specified a specific device.
+         final String? specifiedDeviceId = topLevelResults[FlutterGlobalOptions.kDeviceIdOption] as String?;
+         if (specifiedDeviceId != null) {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 655825cbd29c..ec05e2050652 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15842,6 +15842,8 @@ with pkgs;
     recurseIntoAttrs (callPackage ../development/compilers/flutter { });
   flutter-unwrapped = flutterPackages.stable;
   flutter = flutterPackages.wrapFlutter flutter-unwrapped;
+  flutter-3_13_8 = flutterPackages.wrapFlutter flutterPackages.v3_13_8;
+  flutter-3_13_8-unwrapped = flutterPackages.v3_13_8;
 
   fnm = callPackage ../development/tools/fnm {
     inherit (darwin.apple_sdk.frameworks) DiskArbitration Foundation Security;
