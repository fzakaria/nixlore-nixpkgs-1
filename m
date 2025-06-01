From: "DaniD3v" <sch220233@spengergasse.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] doc/packages: document buildSddmThemePackage
Date: Sun, 01 Jun 2025 10:45:44 +0000
Message-ID: <412905.patch.2702f40d558c@nixpkgs.nixlore.dev>
In-Reply-To: <412905@nixpkgs.nixlore.dev>
References: <412905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412905/commits/2702f40d558c829cce05273d91cae81b8ca6cb7c
X-GitHub-Login: DaniD3v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 doc/nav.json                                  |  4 +
 doc/packages/sddm.section.md                  | 93 +++++++++++++++++++
 doc/redirects.json                            | 21 +++++
 doc/release-notes/rl-2611.section.md          |  2 +
 .../services/display-managers/sddm.nix        |  1 +
 5 files changed, 121 insertions(+)
 create mode 100644 doc/packages/sddm.section.md

diff --git a/doc/nav.json b/doc/nav.json
index fcd077f8abf5..420ef95ddf3e 100644
--- a/doc/nav.json
+++ b/doc/nav.json
@@ -737,6 +737,10 @@
               "id": "packer",
               "file": "packages/packer.section.md"
             },
+            {
+              "id": "sddm",
+              "file": "packages/sddm.section.md"
+            },
             {
               "id": "shell-helpers",
               "file": "packages/shell-helpers.section.md"
diff --git a/doc/packages/sddm.section.md b/doc/packages/sddm.section.md
new file mode 100644
index 000000000000..1fb9d9766177
--- /dev/null
+++ b/doc/packages/sddm.section.md
@@ -0,0 +1,93 @@
+# SDDM {#sec-sddm}
+
+## buildSddmThemePackage {#sec-sddm-buildSddmThemePackage}
+
+`buildSddmThemePackage` packages a theme for SDDM, for use with `services.displayManager.sddm.themePackage`.
+
+### Inputs {#sec-sddm-buildSddmThemePackage-inputs}
+
+`buildSddmThemePackage` accepts the arguments of `stdenvNoCC.mkDerivation`, plus:
+
+`srcThemeDir` (String; _optional_)
+
+: The directory in `src` that contains the theme, i.e. its `metadata.desktop`.
+  Set it when the theme is not at the root of the source, such as in repositories with several themes.
+
+: _Default:_ `"."`
+
+`configPath` (String)
+
+: The theme's config file, such as `theme.conf`, relative to `srcThemeDir`.
+  `configOverrides` are applied on top of it.
+
+`configOverrides` (Attribute set; _optional_)
+
+: Settings to change in the `[General]` section of the theme's SDDM config file.
+  For example, `{ background = "${./wallpaper.png}"; }` sets the background image of themes that support it.
+
+: _Default:_ `{ }`
+
+`sddmBuildInputs` (List of packages; _optional_)
+
+: Qt modules the theme's QML imports, e.g. `qt6.qtsvg`.
+  SDDM runs the theme in its greeter, so the NixOS module adds these to the SDDM package instead of the theme.
+
+: _Default:_ `[ ]`
+
+### Passthru outputs {#sec-sddm-buildSddmThemePackage-passthru}
+
+`withConfig` (Function)
+
+: `<pkg>.withConfig { … }` rebuilds the theme with a different set of `configOverrides`.
+
+`testGreeter` (Package)
+
+: To preview a theme, run `nix run -f . <pkg>.testGreeter`.
+  It opens the SDDM greeter in a test window.
+
+### Examples {#sec-sddm-buildSddmThemePackage-examples}
+
+:::{.example #ex-buildSddmThemePackage-elegant}
+
+# Packaging a theme
+
+```nix
+{
+  buildSddmThemePackage,
+  fetchFromGitHub,
+  kdePackages,
+}:
+buildSddmThemePackage {
+  pname = "elegant-sddm";
+  version = "0-unstable-2024-03-30";
+
+  src = fetchFromGitHub {
+    # ...
+  };
+
+  srcThemeDir = "Elegant"; # The directory containing `metadata.desktop`
+  configPath = "theme.conf"; # The `ConfigFile` in `metadata.desktop`
+
+  sddmBuildInputs = [
+    kdePackages.qt5compat
+  ];
+}
+```
+
+:::
+
+:::{.example #ex-buildSddmThemePackage-withConfig}
+
+# Changing a theme's settings
+
+`withConfig` replaces the theme's `configOverrides`, here to use a different background in NixOS:
+
+```nix
+{
+  services.displayManager.sddm.themePackage = pkgs.elegant-sddm.withConfig {
+    background = "${./wallpaper.png}";
+  };
+}
+```
+
+:::
diff --git a/doc/redirects.json b/doc/redirects.json
index 1c1d58869de8..c13b49fbac05 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -891,6 +891,27 @@
   "sec-problems": [
     "index.html#sec-problems"
   ],
+  "sec-sddm": [
+    "index.html#sec-sddm"
+  ],
+  "sec-sddm-buildSddmThemePackage": [
+    "index.html#sec-sddm-buildSddmThemePackage"
+  ],
+  "sec-sddm-buildSddmThemePackage-inputs": [
+    "index.html#sec-sddm-buildSddmThemePackage-inputs"
+  ],
+  "sec-sddm-buildSddmThemePackage-passthru": [
+    "index.html#sec-sddm-buildSddmThemePackage-passthru"
+  ],
+  "sec-sddm-buildSddmThemePackage-examples": [
+    "index.html#sec-sddm-buildSddmThemePackage-examples"
+  ],
+  "ex-buildSddmThemePackage-elegant": [
+    "index.html#ex-buildSddmThemePackage-elegant"
+  ],
+  "ex-buildSddmThemePackage-withConfig": [
+    "index.html#ex-buildSddmThemePackage-withConfig"
+  ],
   "sec-using-llvm": [
     "index.html#sec-using-llvm"
   ],
diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 0fcee2392c7d..af784e4b6cc3 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -455,6 +455,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [`buildSddmThemePackage`](#sec-sddm-buildSddmThemePackage) has been added to package SDDM themes for `services.displayManager.sddm.themePackage`.
+
 - `super-productivity` has been updated. The binary has been renamed from `super-productivity` to `superproductivity`. A symlink from the old name is provided for backward compatibility.
 
 - `buildFHSEnv`, `appimageTools.wrapAppImage`, and `appimageTools.wrapType2` now support the `finalAttrs` pattern. When using `wrapAppImage`, it is now recommended to pass the extracted AppImage to the `contents` attribute (instead of `src`), to avoid shadowing `src`. Passing the extracted contents to `src` is now deprecated and will be removed in a future release.
diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
index 344626765b31..141bab018abb 100644
--- a/nixos/modules/services/display-managers/sddm.nix
+++ b/nixos/modules/services/display-managers/sddm.nix
@@ -219,6 +219,7 @@ in
         It overrides values in the `[General]` section of the theme's config.
 
         New themes can be packaged with `pkgs.buildSddmThemePackage`.
+        See https://nixos.org/manual/nixpkgs/unstable/#sec-sddm-buildSddmThemePackage
       ''
     )
     (mkRenamedOptionModule
