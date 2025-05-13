From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] treefmt: move `withConfig` and `buildConfig` into common file
Date: Tue, 13 May 2025 06:53:43 +0000
Message-ID: <406685.patch.cb6df4cf6196@nixpkgs.nixlore.dev>
In-Reply-To: <406685@nixpkgs.nixlore.dev>
References: <406685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406685/commits/cb6df4cf6196552bf64ebd75eda1eb33bb1b3c3f
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds support for `:doc` in the nix repl and allows us to generate
docs for the functions using `nixdoc` if we choose.
---
 pkgs/by-name/tr/treefmt/build-config.nix | 30 --------
 pkgs/by-name/tr/treefmt/lib.nix          | 88 ++++++++++++++++++++++++
 pkgs/by-name/tr/treefmt/package.nix      | 32 ++-------
 pkgs/by-name/tr/treefmt/with-config.nix  | 32 ---------
 4 files changed, 92 insertions(+), 90 deletions(-)
 delete mode 100644 pkgs/by-name/tr/treefmt/build-config.nix
 create mode 100644 pkgs/by-name/tr/treefmt/lib.nix
 delete mode 100644 pkgs/by-name/tr/treefmt/with-config.nix

diff --git a/pkgs/by-name/tr/treefmt/build-config.nix b/pkgs/by-name/tr/treefmt/build-config.nix
deleted file mode 100644
index c4eb298a051c..000000000000
--- a/pkgs/by-name/tr/treefmt/build-config.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  formats,
-}:
-module:
-let
-  settingsFormat = formats.toml { };
-  configuration = lib.evalModules {
-    modules = [
-      {
-        _file = ./build-config.nix;
-        freeformType = settingsFormat.type;
-      }
-      {
-        # Wrap user's modules with a default file location
-        _file = "<treefmt.buildConfig args>";
-        imports = lib.toList module;
-      }
-    ];
-  };
-  settingsFile = settingsFormat.generate "treefmt.toml" configuration.config;
-in
-settingsFile.overrideAttrs {
-  passthru = {
-    format = settingsFormat;
-    settings = configuration.config;
-    inherit (configuration) _module options;
-    optionType = configuration.type;
-  };
-}
diff --git a/pkgs/by-name/tr/treefmt/lib.nix b/pkgs/by-name/tr/treefmt/lib.nix
new file mode 100644
index 000000000000..f2b28355c0a4
--- /dev/null
+++ b/pkgs/by-name/tr/treefmt/lib.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  runCommand,
+  formats,
+  treefmt,
+  makeBinaryWrapper,
+}:
+{
+  /**
+    Wrap treefmt, configured using structured settings.
+
+    # Type
+
+    ```
+    AttrSet -> Derivation
+    ```
+
+    # Inputs
+
+    - `name`: `String` (default `"treefmt-configured"`)
+    - `settings`: `Module` (default `{ }`)
+    - `runtimeInputs`: `[Derivation]` (default `[ ]`)
+  */
+  withConfig =
+    {
+      name ? "treefmt-with-config",
+      settings ? { },
+      runtimeInputs ? [ ],
+    }:
+    runCommand name
+      {
+        nativeBuildInputs = [ makeBinaryWrapper ];
+        treefmtExe = lib.getExe treefmt;
+        binPath = lib.makeBinPath runtimeInputs;
+        passthru = { inherit runtimeInputs; };
+        configFile = treefmt.buildConfig {
+          # Wrap user's modules with a default file location
+          _file = "<treefmt.withConfig settings arg>";
+          imports = lib.toList settings;
+        };
+        inherit (treefmt) meta version;
+      }
+      ''
+        mkdir -p $out/bin
+        makeWrapper \
+          $treefmtExe \
+          $out/bin/treefmt \
+          --prefix PATH : "$binPath" \
+          --add-flags "--config-file $configFile"
+      '';
+
+  /**
+    Build a treefmt config file from structured settings.
+
+    # Type
+
+    ```
+    Module -> Derivation
+    ```
+  */
+  buildConfig =
+    module:
+    let
+      settingsFormat = formats.toml { };
+      configuration = lib.evalModules {
+        modules = [
+          {
+            _file = ./build-config.nix;
+            freeformType = settingsFormat.type;
+          }
+          {
+            # Wrap user's modules with a default file location
+            _file = "<treefmt.buildConfig args>";
+            imports = lib.toList module;
+          }
+        ];
+      };
+      settingsFile = settingsFormat.generate "treefmt.toml" configuration.config;
+    in
+    settingsFile.overrideAttrs {
+      passthru = {
+        format = settingsFormat;
+        settings = configuration.config;
+        inherit (configuration) _module options;
+        optionType = configuration.type;
+      };
+    };
+}
diff --git a/pkgs/by-name/tr/treefmt/package.nix b/pkgs/by-name/tr/treefmt/package.nix
index a53ec2dab15a..5a3eeea13c59 100644
--- a/pkgs/by-name/tr/treefmt/package.nix
+++ b/pkgs/by-name/tr/treefmt/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildGoModule,
-  callPackage,
   callPackages,
   fetchFromGitHub,
 }:
@@ -30,33 +29,10 @@ buildGoModule rec {
   ];
 
   passthru = {
-    /**
-      Wrap treefmt, configured using structured settings.
-
-      # Type
-
-      ```
-      AttrSet -> Derivation
-      ```
-
-      # Inputs
-
-      - `name`: `String` (default `"treefmt-configured"`)
-      - `settings`: `Module` (default `{ }`)
-      - `runtimeInputs`: `[Derivation]` (default `[ ]`)
-    */
-    withConfig = callPackage ./with-config.nix { };
-
-    /**
-      Build a treefmt config file from structured settings.
-
-      # Type
-
-      ```
-      Module -> Derivation
-      ```
-    */
-    buildConfig = callPackage ./build-config.nix { };
+    inherit (callPackages ./lib.nix { })
+      withConfig
+      buildConfig
+      ;
 
     tests = callPackages ./tests.nix { };
   };
diff --git a/pkgs/by-name/tr/treefmt/with-config.nix b/pkgs/by-name/tr/treefmt/with-config.nix
deleted file mode 100644
index bf139f07d9dd..000000000000
--- a/pkgs/by-name/tr/treefmt/with-config.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  runCommand,
-  treefmt,
-  makeBinaryWrapper,
-}:
-{
-  name ? "treefmt-with-config",
-  settings ? { },
-  runtimeInputs ? [ ],
-}:
-runCommand name
-  {
-    nativeBuildInputs = [ makeBinaryWrapper ];
-    treefmtExe = lib.getExe treefmt;
-    binPath = lib.makeBinPath runtimeInputs;
-    passthru = { inherit runtimeInputs; };
-    configFile = treefmt.buildConfig {
-      # Wrap user's modules with a default file location
-      _file = "<treefmt.withConfig settings arg>";
-      imports = lib.toList settings;
-    };
-    inherit (treefmt) meta version;
-  }
-  ''
-    mkdir -p $out/bin
-    makeWrapper \
-      $treefmtExe \
-      $out/bin/treefmt \
-      --prefix PATH : "$binPath" \
-      --add-flags "--config-file $configFile"
-  ''
