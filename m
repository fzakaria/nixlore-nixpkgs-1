From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] buildSddmThemePackage: init package builder for SDDM themes
Date: Sun, 01 Jun 2025 10:45:33 +0000
Message-ID: <412905.patch.6d5ec5bd3f02@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/6d5ec5bd3f023c0c7494fd52a82369cc6590cab8
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Each theme was packaged differently, patched its config with
substituteInPlace, and had to be added to
`services.displayManager.sddm.extraPackages` for sddm to find its
propagated QML dependencies.

The builder writes `configOverrides` to the theme's `.user` config and
exposes `sddmBuildInputs` for the NixOS module to add to the greeter.
---
 .../build-sddm-theme-package.nix              | 108 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 +
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/build-support/build-sddm-theme-package.nix

diff --git a/pkgs/build-support/build-sddm-theme-package.nix b/pkgs/build-support/build-sddm-theme-package.nix
new file mode 100644
index 000000000000..bcc52bee7737
--- /dev/null
+++ b/pkgs/build-support/build-sddm-theme-package.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  formats,
+  stdenvNoCC,
+  # testGreeter dependencies
+  writeShellScriptBin,
+  kdePackages,
+}:
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [
+    "sddmBuildInputs"
+    "srcThemeDir"
+    "configPath"
+    "configOverrides"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      # BuildInputs to add to the sddm package.
+      sddmBuildInputs ? [ ],
+      # Directory that should be copied to `$out/share/sddm/themes/`
+      srcThemeDir ? ".",
+      # Path to the `<theme>.conf` file
+      configPath,
+      # Override values in the `<theme>.conf` file
+      configOverrides ? { },
+
+      passthru ? { },
+      meta ? { },
+      ...
+    }:
+    let
+      themeOutPath = "share/sddm/themes/${finalAttrs.pname}";
+    in
+    {
+      __structuredAttrs = true;
+      strictDeps = true;
+
+      dontConfigure = true;
+      dontBuild = true;
+
+      patchPhase =
+        let
+          iniFormat = formats.ini { };
+          configOverridesFile = iniFormat.generate "${finalAttrs.pname}-config-overrides" {
+            General = configOverrides;
+          };
+        in
+        ''
+          runHook prePatch
+
+          if [[ ! -f "${srcThemeDir}/metadata.desktop" ]]; then
+            echo "buildSddmThemePackage: metadata.desktop not found in '${srcThemeDir}'" >&2
+            exit 1
+          fi
+
+          if [[ ! -f "${srcThemeDir}/${configPath}" ]]; then
+            echo "buildSddmThemePackage: configPath '${configPath}' not found in '${srcThemeDir}'" >&2
+            exit 1
+          fi
+
+          # Override `metadata.desktop` to point to the supplied `configPath`.
+          # This is sometimes needed to select a theme in packages with multiple themes.
+          sed -i \
+            "s|ConfigFile=.*\\.conf|ConfigFile=${configPath}|" \
+            "${srcThemeDir}/metadata.desktop"
+
+          ${lib.optionalString (
+            configOverrides != { }
+          ) ''ln -sf ${configOverridesFile} "${srcThemeDir}/${configPath}.user"''}
+
+          runHook postPatch
+        '';
+
+      installPhase = ''
+        runHook preInstall
+
+        mkdir -p "$out/${themeOutPath}"
+        cp -r "${srcThemeDir}"/* "$out/${themeOutPath}"
+
+        runHook postInstall
+      '';
+
+      passthru = passthru // {
+        sddmThemeDir = "${finalAttrs.finalPackage}/${themeOutPath}";
+
+        # Add the dependencies this theme needs to the given sddm package
+        sddmPackageWith =
+          sddm:
+          sddm.override (old: {
+            extraPackages = old.extraPackages or [ ] ++ sddmBuildInputs;
+          });
+
+        testGreeter = writeShellScriptBin "${finalAttrs.pname}-test-greeter" ''
+          ${lib.getExe' (finalAttrs.passthru.sddmPackageWith kdePackages.sddm) "sddm-greeter-qt6"} \
+            --test-mode --theme ${finalAttrs.passthru.sddmThemeDir}
+        '';
+      };
+
+      meta = {
+        platforms = lib.platforms.linux;
+      }
+      // meta;
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 20ae6e81f098..7b47af98bb4d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -314,6 +314,8 @@ with pkgs;
 
   buildLakePackage = callPackage ../build-support/lake { };
 
+  buildSddmThemePackage = callPackage ../build-support/build-sddm-theme-package.nix { };
+
   cameractrls-gtk4 = cameractrls.override { withGtk = 4; };
 
   cameractrls-gtk3 = cameractrls.override { withGtk = 3; };
