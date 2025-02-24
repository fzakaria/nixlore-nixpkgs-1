From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] jetbrains.plugins: format with rfc style
Date: Mon, 24 Feb 2025 17:11:54 +0000
Message-ID: <384811.patch.329b67500575@nixpkgs.nixlore.dev>
In-Reply-To: <384811@nixpkgs.nixlore.dev>
References: <384811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384811/commits/329b675005751a161a1fbac8694243e99e139be8
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/plugins/default.nix     | 169 +++++++++---------
 .../editors/jetbrains/plugins/tests.nix       |  10 +-
 2 files changed, 94 insertions(+), 85 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
index af86b016b5a7..6a369768fd1d 100644
--- a/pkgs/applications/editors/jetbrains/plugins/default.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/default.nix
@@ -1,17 +1,19 @@
-{ fetchurl
-, fetchzip
-, lib
-, stdenv
-, callPackage
-, autoPatchelfHook
-, glib
-, darwin
+{
+  fetchurl,
+  fetchzip,
+  lib,
+  stdenv,
+  callPackage,
+  autoPatchelfHook,
+  glib,
+  darwin,
 }:
 
 let
   pluginsJson = builtins.fromJSON (builtins.readFile ./plugins.json);
   specialPluginsInfo = callPackage ./specialPlugins.nix { };
-  fetchPluginSrc = url: hash:
+  fetchPluginSrc =
+    url: hash:
     let
       isJar = lib.hasSuffix ".jar" url;
       fetcher = if isJar then fetchurl else fetchzip;
@@ -23,21 +25,26 @@ let
   files = builtins.mapAttrs (key: value: fetchPluginSrc key value) pluginsJson.files;
   ids = builtins.attrNames pluginsJson.plugins;
 
-  mkPlugin = id: file:
-    if !specialPluginsInfo ? "${id}"
-    then files."${file}"
+  mkPlugin =
+    id: file:
+    if !specialPluginsInfo ? "${id}" then
+      files."${file}"
     else
-      stdenv.mkDerivation ({
-        name = "jetbrains-plugin-${id}";
-        installPhase = ''
-          runHook preInstall
-          mkdir -p $out && cp -r . $out
-          runHook postInstall
-        '';
-        src = files."${file}";
-      } // specialPluginsInfo."${id}");
-
-  selectFile = id: ide: build:
+      stdenv.mkDerivation (
+        {
+          name = "jetbrains-plugin-${id}";
+          installPhase = ''
+            runHook preInstall
+            mkdir -p $out && cp -r . $out
+            runHook postInstall
+          '';
+          src = files."${file}";
+        }
+        // specialPluginsInfo."${id}"
+      );
+
+  selectFile =
+    id: ide: build:
     if !builtins.elem ide pluginsJson.plugins."${id}".compatible then
       throw "Plugin with id ${id} does not support IDE ${ide}"
     else if !pluginsJson.plugins."${id}".builds ? "${build}" then
@@ -47,40 +54,41 @@ let
     else
       pluginsJson.plugins."${id}".builds."${build}";
 
-  byId = builtins.listToAttrs
-    (map
-      (id: {
-        name = id;
-        value = ide: build: mkPlugin id (selectFile id ide build);
-      })
-      ids);
-
-  byName = builtins.listToAttrs
-    (map
-      (id: {
-        name = pluginsJson.plugins."${id}".name;
-        value = byId."${id}";
-      })
-      ids);
-
-
-in {
+  byId = builtins.listToAttrs (
+    map (id: {
+      name = id;
+      value = ide: build: mkPlugin id (selectFile id ide build);
+    }) ids
+  );
+
+  byName = builtins.listToAttrs (
+    map (id: {
+      name = pluginsJson.plugins."${id}".name;
+      value = byId."${id}";
+    }) ids
+  );
+in
+{
   # Only use if you know what youre doing
   raw = { inherit files byId byName; };
 
-  tests = callPackage ./tests.nix {};
+  tests = callPackage ./tests.nix { };
 
-  addPlugins = ide: unprocessedPlugins:
+  addPlugins =
+    ide: unprocessedPlugins:
     let
-
-      processPlugin = plugin:
-        if lib.isDerivation plugin then plugin else
-        if byId ? "${plugin}" then byId."${plugin}" ide.pname ide.buildNumber else
-        if byName ? "${plugin}" then byName."${plugin}" ide.pname ide.buildNumber else
-        throw "Could not resolve plugin ${plugin}";
+      processPlugin =
+        plugin:
+        if lib.isDerivation plugin then
+          plugin
+        else if byId ? "${plugin}" then
+          byId."${plugin}" ide.pname ide.buildNumber
+        else if byName ? "${plugin}" then
+          byName."${plugin}" ide.pname ide.buildNumber
+        else
+          throw "Could not resolve plugin ${plugin}";
 
       plugins = map processPlugin unprocessedPlugins;
-
     in
     stdenv.mkDerivation rec {
       pname = meta.mainProgram + "-with-plugins";
@@ -102,35 +110,36 @@ in {
       inherit (ide) meta;
 
       buildPhase =
-      let
-        appDir = lib.optionalString stdenv.hostPlatform.isDarwin "Applications/${lib.escapeShellArg ide.product}.app";
-        rootDir = if stdenv.hostPlatform.isDarwin then "${appDir}/Contents" else meta.mainProgram;
-      in
-      ''
-        cp -r ${ide} $out
-        chmod +w -R $out
-        rm -f $out/${rootDir}/plugins/plugin-classpath.txt
-
-        (
-          shopt -s nullglob
-
-          IFS=' ' read -ra pluginArray <<< "$newPlugins"
-          for plugin in "''${pluginArray[@]}"; do
-            if [[ "$plugin" == *.jar ]]; then
-              # if the plugin contains a single jar file, link it directly into the plugins folder
-              ln -s "$plugin" $out/${rootDir}/plugins/
-            else
-              # otherwise link the plugin directory itself
-              ln -s "$plugin" -t $out/${rootDir}/plugins/
-            fi
-          done
-
-          for exe in $out/bin/${meta.mainProgram}*; do
-            if [[ -x "$exe" ]]; then
-              substituteInPlace $(realpath "$exe") --replace-warn '${ide.outPath}' $out
-            fi
-          done
-        )
-      '';
+        let
+          appDir = lib.optionalString stdenv.hostPlatform.isDarwin "Applications/${lib.escapeShellArg ide.product}.app";
+          rootDir = if stdenv.hostPlatform.isDarwin then "${appDir}/Contents" else meta.mainProgram;
+        in
+        ''
+          cp -r ${ide} $out
+          chmod +w -R $out
+          rm -f $out/${rootDir}/plugins/plugin-classpath.txt
+
+          (
+            shopt -s nullglob
+
+            IFS=' ' read -ra pluginArray <<< "$newPlugins"
+            for plugin in "''${pluginArray[@]}"; do
+              pluginfiles=($plugin)
+              if [[ "$plugin" == *.jar ]]; then
+                # if the plugin contains a single jar file, link it directly into the plugins folder
+                ln -s "$plugin" $out/${rootDir}/plugins/
+              else
+                # otherwise link the plugin directory itself
+                ln -s "$plugin" -t $out/${rootDir}/plugins/
+              fi
+            done
+
+            for exe in $out/bin/${meta.mainProgram}*; do
+              if [[ -x "$exe" ]]; then
+                substituteInPlace $(realpath "$exe") --replace-warn '${ide.outPath}' $out
+              fi
+            done
+          )
+        '';
     };
 }
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index 975f12df8b9e..bd1ca3199138 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -27,9 +27,9 @@
     in
     writeText "jb-ides" paths;
 
-    clion-with-vim = jetbrains.plugins.addPlugins jetbrains.clion [
-      "ideavim"
-      # test JAR plugins
-      "wakatime"
-    ];
+  clion-with-vim = jetbrains.plugins.addPlugins jetbrains.clion [
+    "ideavim"
+    # test JAR plugins
+    "wakatime"
+  ];
 }
