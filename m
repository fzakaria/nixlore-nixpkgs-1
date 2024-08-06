From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flutter: move build-support/flutter to flutter directory
Date: Tue, 06 Aug 2024 01:39:46 +0000
Message-ID: <332623.patch.a0f3c9ac5026@nixpkgs.nixlore.dev>
In-Reply-To: <332623@nixpkgs.nixlore.dev>
References: <332623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332623/commits/a0f3c9ac5026c1a1c29d3befab8897fd7e570a0a
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rationale:

With the advent of RFC 140, Nixpkgs becomes to promote self-contained package
directories and strongly discourages scattering along the old and deprecated
filesystem hierarchy.

Further, `build-support/flutter/*` is not referenced by any other expressions in
Nixpkgs besides flutter itself.

Further, concentrating all Flutter-related toolset below a same directory
hierarchy (arguably?) eases maintenance and future migrations.
---
 pkgs/build-support/flutter/default.nix        | 208 ------------------
 .../build-flutter-application.nix             | 208 ++++++++++++++++++
 .../development/compilers/flutter/default.nix |   2 +-
 3 files changed, 209 insertions(+), 209 deletions(-)
 delete mode 100644 pkgs/build-support/flutter/default.nix
 create mode 100644 pkgs/development/compilers/flutter/build-support/build-flutter-application.nix

diff --git a/pkgs/build-support/flutter/default.nix b/pkgs/build-support/flutter/default.nix
deleted file mode 100644
index ff6c6b31006f..000000000000
--- a/pkgs/build-support/flutter/default.nix
+++ /dev/null
@@ -1,208 +0,0 @@
-{ lib
-, callPackage
-, runCommand
-, makeWrapper
-, wrapGAppsHook3
-, buildDartApplication
-, cacert
-, glib
-, flutter
-, pkg-config
-, jq
-, yq
-}:
-
-# absolutely no mac support for now
-
-{ pubGetScript ? null
-, flutterBuildFlags ? [ ]
-, targetFlutterPlatform ? "linux"
-, extraWrapProgramArgs ? ""
-, flutterMode ? null
-, ...
-}@args:
-
-let
-  hasEngine = flutter ? engine && flutter.engine != null && flutter.engine.meta.available;
-  flutterMode = args.flutterMode or (if hasEngine then flutter.engine.runtimeMode else "release");
-
-  flutterFlags = lib.optional hasEngine "--local-engine host_${flutterMode}${lib.optionalString (!flutter.engine.isOptimized) "_unopt"}";
-
-  flutterBuildFlags = [
-    "--${flutterMode}"
-  ] ++ (args.flutterBuildFlags or []) ++ flutterFlags;
-
-  builderArgs = rec {
-    universal = args // {
-      inherit flutterMode flutterFlags flutterBuildFlags;
-
-      sdkSetupScript = ''
-        # Pub needs SSL certificates. Dart normally looks in a hardcoded path.
-        # https://github.com/dart-lang/sdk/blob/3.1.0/runtime/bin/security_context_linux.cc#L48
-        #
-        # Dart does not respect SSL_CERT_FILE...
-        # https://github.com/dart-lang/sdk/issues/48506
-        # ...and Flutter does not support --root-certs-file, so the path cannot be manually set.
-        # https://github.com/flutter/flutter/issues/56607
-        # https://github.com/flutter/flutter/issues/113594
-        #
-        # libredirect is of no use either, as Flutter does not pass any
-        # environment variables (including LD_PRELOAD) to the Pub process.
-        #
-        # Instead, Flutter is patched to allow the path to the Dart binary used for
-        # Pub commands to be overriden.
-        export NIX_FLUTTER_PUB_DART="${runCommand "dart-with-certs" { nativeBuildInputs = [ makeWrapper ]; } ''
-          mkdir -p "$out/bin"
-          makeWrapper ${flutter.dart}/bin/dart "$out/bin/dart" \
-            --add-flags "--root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt"
-        ''}/bin/dart"
-
-        export HOME="$NIX_BUILD_TOP"
-        flutter config $flutterFlags --no-analytics &>/dev/null # mute first-run
-        flutter config $flutterFlags --enable-linux-desktop >/dev/null
-      '';
-
-      pubGetScript = args.pubGetScript or "flutter${lib.optionalString hasEngine " --local-engine $flutterMode"} pub get";
-
-      sdkSourceBuilders = {
-        # https://github.com/dart-lang/pub/blob/68dc2f547d0a264955c1fa551fa0a0e158046494/lib/src/sdk/flutter.dart#L81
-        "flutter" = name: runCommand "flutter-sdk-${name}" { passthru.packageRoot = "."; } ''
-          for path in '${flutter}/packages/${name}' '${flutter}/bin/cache/pkg/${name}'; do
-            if [ -d "$path" ]; then
-              ln -s "$path" "$out"
-              break
-            fi
-          done
-
-          if [ ! -e "$out" ]; then
-            echo 1>&2 'The Flutter SDK does not contain the requested package: ${name}!'
-            exit 1
-          fi
-        '';
-        # https://github.com/dart-lang/pub/blob/e1fbda73d1ac597474b82882ee0bf6ecea5df108/lib/src/sdk/dart.dart#L80
-        "dart" = name: runCommand "dart-sdk-${name}" { passthru.packageRoot = "."; } ''
-          for path in '${flutter.dart}/pkg/${name}'; do
-            if [ -d "$path" ]; then
-              ln -s "$path" "$out"
-              break
-            fi
-          done
-
-          if [ ! -e "$out" ]; then
-            echo 1>&2 'The Dart SDK does not contain the requested package: ${name}!'
-            exit 1
-          fi
-        '';
-      };
-
-      extraPackageConfigSetup = ''
-        # https://github.com/flutter/flutter/blob/3.13.8/packages/flutter_tools/lib/src/dart/pub.dart#L755
-        if [ "$('${yq}/bin/yq' '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
-          export TEMP_PACKAGES=$(mktemp)
-          '${jq}/bin/jq' '.packages |= . + [{
-            name: "flutter_gen",
-            rootUri: "flutter_gen",
-            languageVersion: "2.12",
-          }]' "$out" > "$TEMP_PACKAGES"
-          cp "$TEMP_PACKAGES" "$out"
-          rm "$TEMP_PACKAGES"
-          unset TEMP_PACKAGES
-        fi
-      '';
-    };
-
-    linux = universal // {
-      outputs = universal.outputs or [ ] ++ [ "debug" ];
-
-      nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
-        wrapGAppsHook3
-
-        # Flutter requires pkg-config for Linux desktop support, and many plugins
-        # attempt to use it.
-        #
-        # It is available to the `flutter` tool through its wrapper, but it must be
-        # added here as well so the setup hook adds plugin dependencies to the
-        # pkg-config search paths.
-        pkg-config
-      ];
-
-      buildInputs = (universal.buildInputs or [ ]) ++ [ glib ];
-
-      dontDartBuild = true;
-      buildPhase = universal.buildPhase or ''
-        runHook preBuild
-
-        mkdir -p build/flutter_assets/fonts
-
-        flutter build linux -v --split-debug-info="$debug" $flutterBuildFlags
-
-        runHook postBuild
-      '';
-
-      dontDartInstall = true;
-      installPhase = universal.installPhase or ''
-        runHook preInstall
-
-        built=build/linux/*/$flutterMode/bundle
-
-        mkdir -p $out/bin
-        mv $built $out/app
-
-        for f in $(find $out/app -iname "*.desktop" -type f); do
-          install -D $f $out/share/applications/$(basename $f)
-        done
-
-        for f in $(find $out/app -maxdepth 1 -type f); do
-          ln -s $f $out/bin/$(basename $f)
-        done
-
-        # make *.so executable
-        find $out/app -iname "*.so" -type f -exec chmod +x {} +
-
-        # remove stuff like /build/source/packages/ubuntu_desktop_installer/linux/flutter/ephemeral
-        for f in $(find $out/app -executable -type f); do
-          if patchelf --print-rpath "$f" | grep /build; then # this ignores static libs (e,g. libapp.so) also
-            echo "strip RPath of $f"
-            newrp=$(patchelf --print-rpath $f | sed -r "s|/build.*ephemeral:||g" | sed -r "s|/build.*profile:||g")
-            patchelf --set-rpath "$newrp" "$f"
-          fi
-        done
-
-        runHook postInstall
-      '';
-
-      dontWrapGApps = true;
-      extraWrapProgramArgs = ''
-        ''${gappsWrapperArgs[@]} \
-        ${extraWrapProgramArgs}
-      '';
-    };
-
-    web = universal // {
-      dontDartBuild = true;
-      buildPhase = universal.buildPhase or ''
-        runHook preBuild
-
-        mkdir -p build/flutter_assets/fonts
-
-        flutter build web -v $flutterBuildFlags
-
-        runHook postBuild
-      '';
-
-      dontDartInstall = true;
-      installPhase = universal.installPhase or ''
-        runHook preInstall
-
-        cp -r build/web "$out"
-
-        runHook postInstall
-      '';
-    };
-  }.${targetFlutterPlatform} or (throw "Unsupported Flutter host platform: ${targetFlutterPlatform}");
-
-  minimalFlutter = flutter.override { supportedTargetFlutterPlatforms = [ "universal" targetFlutterPlatform ]; };
-
-  buildAppWith = flutter: buildDartApplication.override { dart = flutter; };
-in
-buildAppWith minimalFlutter (builderArgs // { passthru = builderArgs.passthru or { } // { multiShell = buildAppWith flutter builderArgs; }; })
diff --git a/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
new file mode 100644
index 000000000000..ff6c6b31006f
--- /dev/null
+++ b/pkgs/development/compilers/flutter/build-support/build-flutter-application.nix
@@ -0,0 +1,208 @@
+{ lib
+, callPackage
+, runCommand
+, makeWrapper
+, wrapGAppsHook3
+, buildDartApplication
+, cacert
+, glib
+, flutter
+, pkg-config
+, jq
+, yq
+}:
+
+# absolutely no mac support for now
+
+{ pubGetScript ? null
+, flutterBuildFlags ? [ ]
+, targetFlutterPlatform ? "linux"
+, extraWrapProgramArgs ? ""
+, flutterMode ? null
+, ...
+}@args:
+
+let
+  hasEngine = flutter ? engine && flutter.engine != null && flutter.engine.meta.available;
+  flutterMode = args.flutterMode or (if hasEngine then flutter.engine.runtimeMode else "release");
+
+  flutterFlags = lib.optional hasEngine "--local-engine host_${flutterMode}${lib.optionalString (!flutter.engine.isOptimized) "_unopt"}";
+
+  flutterBuildFlags = [
+    "--${flutterMode}"
+  ] ++ (args.flutterBuildFlags or []) ++ flutterFlags;
+
+  builderArgs = rec {
+    universal = args // {
+      inherit flutterMode flutterFlags flutterBuildFlags;
+
+      sdkSetupScript = ''
+        # Pub needs SSL certificates. Dart normally looks in a hardcoded path.
+        # https://github.com/dart-lang/sdk/blob/3.1.0/runtime/bin/security_context_linux.cc#L48
+        #
+        # Dart does not respect SSL_CERT_FILE...
+        # https://github.com/dart-lang/sdk/issues/48506
+        # ...and Flutter does not support --root-certs-file, so the path cannot be manually set.
+        # https://github.com/flutter/flutter/issues/56607
+        # https://github.com/flutter/flutter/issues/113594
+        #
+        # libredirect is of no use either, as Flutter does not pass any
+        # environment variables (including LD_PRELOAD) to the Pub process.
+        #
+        # Instead, Flutter is patched to allow the path to the Dart binary used for
+        # Pub commands to be overriden.
+        export NIX_FLUTTER_PUB_DART="${runCommand "dart-with-certs" { nativeBuildInputs = [ makeWrapper ]; } ''
+          mkdir -p "$out/bin"
+          makeWrapper ${flutter.dart}/bin/dart "$out/bin/dart" \
+            --add-flags "--root-certs-file=${cacert}/etc/ssl/certs/ca-bundle.crt"
+        ''}/bin/dart"
+
+        export HOME="$NIX_BUILD_TOP"
+        flutter config $flutterFlags --no-analytics &>/dev/null # mute first-run
+        flutter config $flutterFlags --enable-linux-desktop >/dev/null
+      '';
+
+      pubGetScript = args.pubGetScript or "flutter${lib.optionalString hasEngine " --local-engine $flutterMode"} pub get";
+
+      sdkSourceBuilders = {
+        # https://github.com/dart-lang/pub/blob/68dc2f547d0a264955c1fa551fa0a0e158046494/lib/src/sdk/flutter.dart#L81
+        "flutter" = name: runCommand "flutter-sdk-${name}" { passthru.packageRoot = "."; } ''
+          for path in '${flutter}/packages/${name}' '${flutter}/bin/cache/pkg/${name}'; do
+            if [ -d "$path" ]; then
+              ln -s "$path" "$out"
+              break
+            fi
+          done
+
+          if [ ! -e "$out" ]; then
+            echo 1>&2 'The Flutter SDK does not contain the requested package: ${name}!'
+            exit 1
+          fi
+        '';
+        # https://github.com/dart-lang/pub/blob/e1fbda73d1ac597474b82882ee0bf6ecea5df108/lib/src/sdk/dart.dart#L80
+        "dart" = name: runCommand "dart-sdk-${name}" { passthru.packageRoot = "."; } ''
+          for path in '${flutter.dart}/pkg/${name}'; do
+            if [ -d "$path" ]; then
+              ln -s "$path" "$out"
+              break
+            fi
+          done
+
+          if [ ! -e "$out" ]; then
+            echo 1>&2 'The Dart SDK does not contain the requested package: ${name}!'
+            exit 1
+          fi
+        '';
+      };
+
+      extraPackageConfigSetup = ''
+        # https://github.com/flutter/flutter/blob/3.13.8/packages/flutter_tools/lib/src/dart/pub.dart#L755
+        if [ "$('${yq}/bin/yq' '.flutter.generate // false' pubspec.yaml)" = "true" ]; then
+          export TEMP_PACKAGES=$(mktemp)
+          '${jq}/bin/jq' '.packages |= . + [{
+            name: "flutter_gen",
+            rootUri: "flutter_gen",
+            languageVersion: "2.12",
+          }]' "$out" > "$TEMP_PACKAGES"
+          cp "$TEMP_PACKAGES" "$out"
+          rm "$TEMP_PACKAGES"
+          unset TEMP_PACKAGES
+        fi
+      '';
+    };
+
+    linux = universal // {
+      outputs = universal.outputs or [ ] ++ [ "debug" ];
+
+      nativeBuildInputs = (universal.nativeBuildInputs or [ ]) ++ [
+        wrapGAppsHook3
+
+        # Flutter requires pkg-config for Linux desktop support, and many plugins
+        # attempt to use it.
+        #
+        # It is available to the `flutter` tool through its wrapper, but it must be
+        # added here as well so the setup hook adds plugin dependencies to the
+        # pkg-config search paths.
+        pkg-config
+      ];
+
+      buildInputs = (universal.buildInputs or [ ]) ++ [ glib ];
+
+      dontDartBuild = true;
+      buildPhase = universal.buildPhase or ''
+        runHook preBuild
+
+        mkdir -p build/flutter_assets/fonts
+
+        flutter build linux -v --split-debug-info="$debug" $flutterBuildFlags
+
+        runHook postBuild
+      '';
+
+      dontDartInstall = true;
+      installPhase = universal.installPhase or ''
+        runHook preInstall
+
+        built=build/linux/*/$flutterMode/bundle
+
+        mkdir -p $out/bin
+        mv $built $out/app
+
+        for f in $(find $out/app -iname "*.desktop" -type f); do
+          install -D $f $out/share/applications/$(basename $f)
+        done
+
+        for f in $(find $out/app -maxdepth 1 -type f); do
+          ln -s $f $out/bin/$(basename $f)
+        done
+
+        # make *.so executable
+        find $out/app -iname "*.so" -type f -exec chmod +x {} +
+
+        # remove stuff like /build/source/packages/ubuntu_desktop_installer/linux/flutter/ephemeral
+        for f in $(find $out/app -executable -type f); do
+          if patchelf --print-rpath "$f" | grep /build; then # this ignores static libs (e,g. libapp.so) also
+            echo "strip RPath of $f"
+            newrp=$(patchelf --print-rpath $f | sed -r "s|/build.*ephemeral:||g" | sed -r "s|/build.*profile:||g")
+            patchelf --set-rpath "$newrp" "$f"
+          fi
+        done
+
+        runHook postInstall
+      '';
+
+      dontWrapGApps = true;
+      extraWrapProgramArgs = ''
+        ''${gappsWrapperArgs[@]} \
+        ${extraWrapProgramArgs}
+      '';
+    };
+
+    web = universal // {
+      dontDartBuild = true;
+      buildPhase = universal.buildPhase or ''
+        runHook preBuild
+
+        mkdir -p build/flutter_assets/fonts
+
+        flutter build web -v $flutterBuildFlags
+
+        runHook postBuild
+      '';
+
+      dontDartInstall = true;
+      installPhase = universal.installPhase or ''
+        runHook preInstall
+
+        cp -r build/web "$out"
+
+        runHook postInstall
+      '';
+    };
+  }.${targetFlutterPlatform} or (throw "Unsupported Flutter host platform: ${targetFlutterPlatform}");
+
+  minimalFlutter = flutter.override { supportedTargetFlutterPlatforms = [ "universal" targetFlutterPlatform ]; };
+
+  buildAppWith = flutter: buildDartApplication.override { dart = flutter; };
+in
+buildAppWith minimalFlutter (builderArgs // { passthru = builderArgs.passthru or { } // { multiShell = buildAppWith flutter builderArgs; }; })
diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index c3ef3ab9db4a..bfc9597f3874 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -56,7 +56,7 @@ let
     (mkCustomFlutter args).overrideAttrs (prev: next: {
       passthru = next.passthru // rec {
         inherit wrapFlutter mkCustomFlutter mkFlutter;
-        buildFlutterApplication = callPackage ../../../build-support/flutter { flutter = wrapFlutter (mkCustomFlutter args); };
+        buildFlutterApplication = callPackage ./build-support/build-flutter-application.nix { flutter = wrapFlutter (mkCustomFlutter args); };
       };
     });
 
