From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vanillatd: cleaning
Date: Wed, 08 Jan 2025 08:04:42 +0000
Message-ID: <372053.patch.df41b4a90489@nixpkgs.nixlore.dev>
In-Reply-To: <372053@nixpkgs.nixlore.dev>
References: <372053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372053/commits/df41b4a9048954861a16d7ab3e7650ccf2203dad
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/va/vanillatd/package.nix         | 209 ++++++------------
 .../va/vanillatd/passthru-packages.nix        | 103 +++++++++
 2 files changed, 167 insertions(+), 145 deletions(-)
 create mode 100644 pkgs/by-name/va/vanillatd/passthru-packages.nix

diff --git a/pkgs/by-name/va/vanillatd/package.nix b/pkgs/by-name/va/vanillatd/package.nix
index 1322e4941d75..73754e32c14c 100644
--- a/pkgs/by-name/va/vanillatd/package.nix
+++ b/pkgs/by-name/va/vanillatd/package.nix
@@ -3,20 +3,27 @@
   stdenv,
   stdenvNoCC,
   fetchFromGitHub,
-  fetchurl,
-  cmake,
-  pkg-config,
-  git,
-  libcxx,
+
+  # buildInputs
   SDL2,
+  libcxx,
   openal,
+
+  # nativeBuildInputs
+  cmake,
+  git,
+  pkg-config,
   imagemagick,
   libicns,
+  copyDesktopItems,
+
+  makeDesktopItem,
+
+  # passthru
+  callPackage,
   symlinkJoin,
-  unar,
   rsync,
-  makeDesktopItem,
-  copyDesktopItems,
+
   appName,
   CMAKE_BUILD_TYPE ? "RelWithDebInfo", # "Choose the type of build, recommended options are: Debug Release RelWithDebInfo"
 }:
@@ -39,19 +46,20 @@ stdenv.mkDerivation (finalAttrs: {
   NIX_CFLAGS_COMPILE = "-Wno-error=format-security";
 
   buildInputs = [
-    libcxx
     SDL2
+    libcxx
     openal
   ];
+
   nativeBuildInputs =
     [
       cmake
-      pkg-config
       git
+      pkg-config
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libicns
       imagemagick
+      libicns
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       copyDesktopItems
@@ -112,6 +120,51 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru =
+    let
+      packages = callPackage ./passthru-packages.nix { inherit appName; };
+    in
+    {
+      inherit packages;
+
+      withPackages =
+        cb:
+        let
+          dataDerivation = symlinkJoin {
+            name = "${appName}-data";
+            paths = if builtins.isFunction cb then cb packages else cb;
+          };
+        in
+        stdenvNoCC.mkDerivation {
+          pname = "${appName}-with-packages";
+          inherit (finalAttrs.finalPackage) version meta;
+
+          buildInputs = [ dataDerivation ] ++ finalAttrs.buildInputs;
+          nativeBuildInputs = [ rsync ];
+
+          phases = [ "buildPhase" ];
+          buildPhase =
+            let
+              Default_Data_Path =
+                if stdenv.isDarwin then
+                  "$out/Applications/${appName}.app/Contents/share/${appName}"
+                else
+                  "$out/share/${appName}";
+            in
+            ''
+              # The default Data_Path() is rely on the Program_Path(), which is the real path of executable, so we need to make executable non symlink here.
+              rsync --archive --mkpath --chmod=a+w ${finalAttrs.finalPackage}/ $out/
+
+              # Symlink the data derivation to the default data path
+              mkdir -p ${builtins.dirOf Default_Data_Path}
+              ln -s ${dataDerivation} ${Default_Data_Path}
+
+              # Fix `error: suspicious ownership or permission on '/nix/store/xxx-0.0.0' for output 'out'; rejecting this build output`
+              chmod 755 $out
+            '';
+        };
+    };
+
   meta = {
     description =
       {
@@ -127,138 +180,4 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ xiaoxiangmoe ];
     platforms = with lib.platforms; darwin ++ linux;
   };
-  passthru = rec {
-    packages =
-      builtins.mapAttrs
-        (
-          name: buildPhase:
-          stdenvNoCC.mkDerivation {
-            inherit name buildPhase;
-            phases = [ "buildPhase" ];
-            nativeBuildInputs = [ unar ];
-            meta = {
-              sourceProvenance = with lib.sourceTypes; [
-                binaryBytecode
-              ];
-              license = with lib.licenses; [
-                unfree
-              ];
-            };
-          }
-        )
-        (
-          if appName == "vanillatd" then
-            let
-              CCDEMO1_ZIP = fetchurl {
-                url = "https://archive.org/download/CommandConquerDemo/cc1demo1.zip";
-                hash = "sha256-KdM4SctFCocmJCbMWbJbql4DO5TC40leyU+BPzvAn4c=";
-              };
-              CCDEMO2_ZIP = fetchurl {
-                url = "https://archive.org/download/CommandConquerDemo/cc1demo2.zip";
-                hash = "sha256-pCgEuE5AFcJur3qUOTmP3GCb/Wp7p7JyVn8Yeq17PEg=";
-              };
-              demo = ''
-                unar -no-directory ${CCDEMO1_ZIP} DEMO.MIX DEMOL.MIX SOUNDS.MIX SPEECH.MIX
-                unar -no-directory ${CCDEMO2_ZIP} DEMOM.MIX
-                mkdir -p $out
-                mv DEMO.MIX $out/demo.mix
-                mv DEMOL.MIX $out/demol.mix
-                mv SOUNDS.MIX $out/sounds.mix
-                mv SPEECH.MIX $out/speech.mix
-                mv DEMOM.MIX $out/demom.mix
-              '';
-            in
-            # see https://github.com/TheAssemblyArmada/Vanilla-Conquer/wiki/Installing-VanillaTD
-            {
-              inherit demo;
-            }
-          else if appName == "vanillara" then
-            let
-              RA95DEMO_ZIP = fetchurl {
-                url = "https://archive.org/download/CommandConquerRedAlert_1020/ra95demo.zip";
-                hash = "sha256-jEi9tTUj6k01OnkU2SNM5OPm9YMu60eztrAFhT6HSNI=";
-              };
-              demo = ''
-                unar -no-directory ${RA95DEMO_ZIP} ra95demo/INSTALL/MAIN.MIX ra95demo/INSTALL/REDALERT.MIX
-                install -D ra95demo/INSTALL/REDALERT.MIX $out/redalert.mix
-                install -D ra95demo/INSTALL/MAIN.MIX $out/main.mix
-              '';
-              REDALERT_ALLIED_ISO = fetchurl {
-                url = "https://archive.org/download/cnc-red-alert/redalert_allied.iso";
-                hash = "sha256-Npx6hSTJetFlcb/Fi3UQEGuP0iLk9LIrRmAI7WgEtdw=";
-              };
-              REDALERT_SOVIETS_ISO = fetchurl {
-                url = "https://archive.org/download/cnc-red-alert/redalert_soviets.iso";
-                hash = "sha256-aJGr+w1BaGaLwX/pU0lMmu6Cgn9pZ2D/aVafBdtds2Q=";
-              };
-              retail-allied = ''
-                unar -output-directory allied -no-directory ${REDALERT_ALLIED_ISO} MAIN.MIX INSTALL/REDALERT.MIX
-                mkdir -p $out/allied/
-                mv allied/INSTALL/REDALERT.MIX $out/redalert.mix
-                mv allied/MAIN.MIX $out/allied/main.mix
-              '';
-              retail-soviet = ''
-                unar -output-directory soviet -no-directory ${REDALERT_SOVIETS_ISO} MAIN.MIX INSTALL/REDALERT.MIX
-                mkdir -p $out/soviet/
-                mv soviet/INSTALL/REDALERT.MIX $out/redalert.mix
-                mv soviet/MAIN.MIX $out/soviet/main.mix
-              '';
-              retail = ''
-                unar -output-directory allied -no-directory ${REDALERT_ALLIED_ISO} MAIN.MIX INSTALL/REDALERT.MIX
-                unar -output-directory soviet -no-directory ${REDALERT_SOVIETS_ISO} MAIN.MIX
-                mkdir -p $out/allied/ $out/soviet/
-                mv allied/INSTALL/REDALERT.MIX $out/redalert.mix
-                mv allied/MAIN.MIX $out/allied/main.mix
-                mv soviet/MAIN.MIX $out/soviet/main.mix
-              '';
-            in
-            # see https://github.com/TheAssemblyArmada/Vanilla-Conquer/wiki/Installing-VanillaRA
-            {
-              inherit
-                demo
-                retail-allied
-                retail-soviet
-                retail
-                ;
-            }
-          else
-            { }
-        );
-    withPackages =
-      cb:
-      let
-        dataDerivation = symlinkJoin {
-          name = "${appName}-data";
-          paths = if builtins.isFunction cb then cb packages else cb;
-        };
-      in
-      stdenvNoCC.mkDerivation {
-        pname = "${appName}-with-packages";
-        inherit (finalAttrs.finalPackage) version meta;
-
-        buildInputs = [ dataDerivation ] ++ finalAttrs.buildInputs;
-        nativeBuildInputs = [ rsync ];
-
-        phases = [ "buildPhase" ];
-        buildPhase =
-          let
-            Default_Data_Path =
-              if stdenv.isDarwin then
-                "$out/Applications/${appName}.app/Contents/share/${appName}"
-              else
-                "$out/share/${appName}";
-          in
-          ''
-            # The default Data_Path() is rely on the Program_Path(), which is the real path of executable, so we need to make executable non symlink here.
-            rsync --archive --mkpath --chmod=a+w ${finalAttrs.finalPackage}/ $out/
-
-            # Symlink the data derivation to the default data path
-            mkdir -p ${builtins.dirOf Default_Data_Path}
-            ln -s ${dataDerivation} ${Default_Data_Path}
-
-            # Fix `error: suspicious ownership or permission on '/nix/store/xxx-0.0.0' for output 'out'; rejecting this build output`
-            chmod 755 $out
-          '';
-      };
-  };
 })
diff --git a/pkgs/by-name/va/vanillatd/passthru-packages.nix b/pkgs/by-name/va/vanillatd/passthru-packages.nix
new file mode 100644
index 000000000000..145871ef806e
--- /dev/null
+++ b/pkgs/by-name/va/vanillatd/passthru-packages.nix
@@ -0,0 +1,103 @@
+{
+  lib,
+  stdenvNoCC,
+  unar,
+  appName,
+  fetchurl,
+  ...
+}:
+builtins.mapAttrs
+  (
+    name: buildPhase:
+    stdenvNoCC.mkDerivation {
+      inherit name buildPhase;
+      phases = [ "buildPhase" ];
+      nativeBuildInputs = [ unar ];
+      meta = {
+        sourceProvenance = with lib.sourceTypes; [
+          binaryBytecode
+        ];
+        license = with lib.licenses; [
+          unfree
+        ];
+      };
+    }
+  )
+  (
+    if appName == "vanillatd" then
+      let
+        CCDEMO1_ZIP = fetchurl {
+          url = "https://archive.org/download/CommandConquerDemo/cc1demo1.zip";
+          hash = "sha256-KdM4SctFCocmJCbMWbJbql4DO5TC40leyU+BPzvAn4c=";
+        };
+        CCDEMO2_ZIP = fetchurl {
+          url = "https://archive.org/download/CommandConquerDemo/cc1demo2.zip";
+          hash = "sha256-pCgEuE5AFcJur3qUOTmP3GCb/Wp7p7JyVn8Yeq17PEg=";
+        };
+        demo = ''
+          unar -no-directory ${CCDEMO1_ZIP} DEMO.MIX DEMOL.MIX SOUNDS.MIX SPEECH.MIX
+          unar -no-directory ${CCDEMO2_ZIP} DEMOM.MIX
+          mkdir -p $out
+          mv DEMO.MIX $out/demo.mix
+          mv DEMOL.MIX $out/demol.mix
+          mv SOUNDS.MIX $out/sounds.mix
+          mv SPEECH.MIX $out/speech.mix
+          mv DEMOM.MIX $out/demom.mix
+        '';
+      in
+      # see https://github.com/TheAssemblyArmada/Vanilla-Conquer/wiki/Installing-VanillaTD
+      {
+        inherit demo;
+      }
+    else if appName == "vanillara" then
+      let
+        RA95DEMO_ZIP = fetchurl {
+          url = "https://archive.org/download/CommandConquerRedAlert_1020/ra95demo.zip";
+          hash = "sha256-jEi9tTUj6k01OnkU2SNM5OPm9YMu60eztrAFhT6HSNI=";
+        };
+        demo = ''
+          unar -no-directory ${RA95DEMO_ZIP} ra95demo/INSTALL/MAIN.MIX ra95demo/INSTALL/REDALERT.MIX
+          install -D ra95demo/INSTALL/REDALERT.MIX $out/redalert.mix
+          install -D ra95demo/INSTALL/MAIN.MIX $out/main.mix
+        '';
+        REDALERT_ALLIED_ISO = fetchurl {
+          url = "https://archive.org/download/cnc-red-alert/redalert_allied.iso";
+          hash = "sha256-Npx6hSTJetFlcb/Fi3UQEGuP0iLk9LIrRmAI7WgEtdw=";
+        };
+        REDALERT_SOVIETS_ISO = fetchurl {
+          url = "https://archive.org/download/cnc-red-alert/redalert_soviets.iso";
+          hash = "sha256-aJGr+w1BaGaLwX/pU0lMmu6Cgn9pZ2D/aVafBdtds2Q=";
+        };
+        retail-allied = ''
+          unar -output-directory allied -no-directory ${REDALERT_ALLIED_ISO} MAIN.MIX INSTALL/REDALERT.MIX
+          mkdir -p $out/allied/
+          mv allied/INSTALL/REDALERT.MIX $out/redalert.mix
+          mv allied/MAIN.MIX $out/allied/main.mix
+        '';
+        retail-soviet = ''
+          unar -output-directory soviet -no-directory ${REDALERT_SOVIETS_ISO} MAIN.MIX INSTALL/REDALERT.MIX
+          mkdir -p $out/soviet/
+          mv soviet/INSTALL/REDALERT.MIX $out/redalert.mix
+          mv soviet/MAIN.MIX $out/soviet/main.mix
+        '';
+        retail = ''
+          unar -output-directory allied -no-directory ${REDALERT_ALLIED_ISO} MAIN.MIX INSTALL/REDALERT.MIX
+          unar -output-directory soviet -no-directory ${REDALERT_SOVIETS_ISO} MAIN.MIX
+          mkdir -p $out/allied/ $out/soviet/
+          mv allied/INSTALL/REDALERT.MIX $out/redalert.mix
+          mv allied/MAIN.MIX $out/allied/main.mix
+          mv soviet/MAIN.MIX $out/soviet/main.mix
+        '';
+      in
+      # see https://github.com/TheAssemblyArmada/Vanilla-Conquer/wiki/Installing-VanillaRA
+      {
+        inherit
+          demo
+          retail-allied
+          retail-soviet
+          retail
+          ;
+      }
+    else
+      { }
+  )
