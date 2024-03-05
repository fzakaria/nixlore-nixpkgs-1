From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] darwin.installBinaryPackage: Add support for finalAttrs
Date: Tue, 05 Mar 2024 13:05:09 +0000
Message-ID: <293498.patch.7a473d36240b@nixpkgs.nixlore.dev>
In-Reply-To: <293498@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498/commits/7a473d36240b0ebdc29414ffc005702be1cfc1b4
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../darwin/install-binary-package/default.nix | 113 ++++++++++--------
 1 file changed, 60 insertions(+), 53 deletions(-)

diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
index 688f2f80ad5e..a97d25d8acad 100644
--- a/pkgs/os-specific/darwin/install-binary-package/default.nix
+++ b/pkgs/os-specific/darwin/install-binary-package/default.nix
@@ -6,56 +6,63 @@
   libarchive,
 }:
 
-{
-  appName ? ".",
-  nativeBuildInputs ? [ ],
-  sourceRoot ? ".",
-  ...
-}@args:
-
-let
-  unpackDmgPkg = makeSetupHook {
-    name = "unpack-dmg-pkg";
-    propagatedBuildInputs = [
-      _7zz
-      libarchive
-    ];
-  } ./unpack-dmg-pkg.sh;
-  hasPhase = args: phase: if args ? "${phase}" then false else true;
-in
-stdenvNoCC.mkDerivation (
-  args
-  // {
-    dontMakeSourcesWritable = args.dontMakeSourcesWritable or true;
-    dontPatch = args.dontPatch or hasPhase args "patchPhase";
-    dontConfigure = args.dontConfigure or hasPhase args "configurePhase";
-    dontBuild = args.dontBuild or hasPhase args "buildPhase";
-    dontStrip = args.dontStrip or hasPhase args "stringPhase";
-    dontFixup = args.dontFixup or hasPhase args "fixupPhase";
-    dontCheck = args.dontCheck or hasPhase args "checkPhase";
-    doInstallCheck = args.doInstallCheck or false;
-
-    sourceRoot = if sourceRoot == "" then "" else "${args.pname}/${sourceRoot}";
-
-    nativeBuildInputs = [ unpackDmgPkg ] ++ nativeBuildInputs;
-
-    installPhase =
-      args.installPhase or ''
-        runHook preInstall
-
-        mkdir -p $out/Applications
-        cp -R "${appName}" $out/Applications \
-          || (echo "ERROR: Missing ${appName} directory:"; find . -depth 2 | head -100)
-
-        runHook postInstall
-      '';
-
-    installCheckPhase = args.installCheckPhase or null;
-
-    meta = {
-      sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
-      platforms = lib.platforms.darwin;
-    }
-    // (args.meta or { });
-  }
-)
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [
+    "appName"
+    "sourceRoot"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      appName ? ".",
+      nativeBuildInputs ? [ ],
+      sourceRoot ? ".",
+      ...
+    }@attrs:
+    let
+      unpackDmgPkg = makeSetupHook {
+        name = "unpack-dmg-pkg";
+        propagatedBuildInputs = [
+          _7zz
+          libarchive
+        ];
+      } ./unpack-dmg-pkg.sh;
+      hasPhase = args: phase: if args ? "${phase}" then false else true;
+    in
+    {
+      dontMakeSourcesWritable = attrs.dontMakeSourcesWritable or true;
+      dontPatch = attrs.dontPatch or hasPhase attrs "patchPhase";
+      dontConfigure = attrs.dontConfigure or hasPhase attrs "configurePhase";
+      dontBuild = attrs.dontBuild or hasPhase attrs "buildPhase";
+      dontStrip = attrs.dontStrip or hasPhase attrs "stringPhase";
+      dontFixup = attrs.dontFixup or hasPhase attrs "fixupPhase";
+      dontCheck = attrs.dontCheck or hasPhase attrs "checkPhase";
+      doInstallCheck = attrs.doInstallCheck or false;
+
+      sourceRoot = if sourceRoot == "" then "" else "${attrs.pname}/${sourceRoot}";
+
+      nativeBuildInputs = [ unpackDmgPkg ] ++ nativeBuildInputs;
+
+      installPhase =
+        attrs.installPhase or ''
+          runHook preInstall
+
+          mkdir -p $out/Applications
+          cp -R "${appName}" $out/Applications \
+            || (echo "ERROR: Missing ${appName} directory:"; find . -depth 2 | head -100)
+
+          runHook postInstall
+        '';
+
+      installCheckPhase = attrs.installCheckPhase or null;
+
+      meta = {
+        sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+        platforms = lib.platforms.darwin;
+      }
+      // (attrs.meta or { });
+    };
+}
