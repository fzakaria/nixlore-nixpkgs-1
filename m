From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] jetbrains: move test to package
Date: Sat, 03 May 2025 19:55:16 +0000
Message-ID: <403994.patch.ac79160520d7@nixpkgs.nixlore.dev>
In-Reply-To: <403994@nixpkgs.nixlore.dev>
References: <403994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403994/commits/ac79160520d75ac21e84eff4ab77630632cd6fae
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 -
 nixos/tests/jetbrains/default.nix             |  8 --
 nixos/tests/jetbrains/plugins-available.nix   |  2 +-
 .../editors/jetbrains/default.nix             |  6 +-
 .../editors/jetbrains/plugins/tests.nix       | 73 ++++++++++++++++---
 pkgs/applications/editors/jetbrains/readme.md |  4 +-
 6 files changed, 68 insertions(+), 26 deletions(-)
 delete mode 100644 nixos/tests/jetbrains/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 75f9a9b0b1e2..a00ce39bdf4f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -672,7 +672,6 @@ in
   jellyfin = handleTest ./jellyfin.nix { };
   jenkins = handleTest ./jenkins.nix { };
   jenkins-cli = handleTest ./jenkins-cli.nix { };
-  jetbrains = import ./jetbrains/default.nix { inherit runTest; };
   jibri = handleTest ./jibri.nix { };
   jirafeau = handleTest ./jirafeau.nix { };
   jitsi-meet = handleTest ./jitsi-meet.nix { };
diff --git a/nixos/tests/jetbrains/default.nix b/nixos/tests/jetbrains/default.nix
deleted file mode 100644
index 0a387f0a7abe..000000000000
--- a/nixos/tests/jetbrains/default.nix
+++ /dev/null
@@ -1,8 +0,0 @@
-{
-  runTest,
-}:
-{
-  plugins-available = runTest {
-    imports = [ ./plugins-available.nix ];
-  };
-}
diff --git a/nixos/tests/jetbrains/plugins-available.nix b/nixos/tests/jetbrains/plugins-available.nix
index 1dd8e3d5c36b..3b74ebae361c 100644
--- a/nixos/tests/jetbrains/plugins-available.nix
+++ b/nixos/tests/jetbrains/plugins-available.nix
@@ -5,7 +5,7 @@ let
   idea = (
     pkgs.jetbrains.plugins.addPlugins pkgs.jetbrains.idea-community-src [
       # This is a "normal plugin", it's output must be linked into /idea-community/plugins.
-      "ideavim"
+      "nixidea"
       # This is a plugin where the output contains a single JAR file. This JAR file needs to be linked directly in /idea-community/plugins.
       "wakatime"
     ]
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 1d4ff876f3c9..71eaaa2e9ba2 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -10,7 +10,6 @@ in
   stdenv,
   callPackage,
   fetchurl,
-  nixosTests,
 
   jdk,
   zlib,
@@ -78,7 +77,7 @@ let
       extraWrapperArgs ? [ ],
       extraLdPath ? [ ],
       extraBuildInputs ? [ ],
-      extraTests ? [ ],
+      extraTests ? { },
     }:
     mkJetBrainsProductCore {
       inherit
@@ -278,9 +277,6 @@ rec {
     pname = "idea-community";
     extraBuildInputs = [ stdenv.cc.cc ];
     fromSource = true;
-    extraTests = {
-      nixos-plugins-available = nixosTests.jetbrains.plugins-available;
-    };
   };
 
   idea-community =
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index 4317e0a9f4b1..28cd17f81ce3 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -2,6 +2,7 @@
   jetbrains,
   symlinkJoin,
   lib,
+  runCommand,
   # If not set, all IDEs are tested.
   ideName ? null,
 }:
@@ -9,17 +10,19 @@
 let
 
   # Known broken plugins, PLEASE remove entries here whenever possible.
-  brokenPlugins = [
+  broken-plugins = [
     "github-copilot" # GitHub Copilot: https://github.com/NixOS/nixpkgs/issues/400317
   ];
 
-  ideNames =
+  ides =
     if ideName == null then
       with jetbrains;
       [
+        aqua
         clion
         datagrip
         dataspell
+        gateway
         goland
         idea-community
         idea-ultimate
@@ -31,6 +34,7 @@ let
         ruby-mine
         rust-rover
         webstorm
+        writerside
       ]
     else
       [ (jetbrains.${ideName}) ];
@@ -43,15 +47,15 @@ in
     in
     symlinkJoin {
       name = "jetbrains-test-plugins-empty";
-      paths = (map modify-ide ideNames);
+      paths = (map modify-ide ides);
     };
 
   # Test all plugins. This will only build plugins compatible with the IDE and version. It will fail if the plugin is marked
   # as compatible, but the build version is somehow not in the "builds" map (as that would indicate that something with update_plugins.py went wrong).
   all =
     let
-      pluginsJson = builtins.fromJSON (builtins.readFile ./plugins.json);
-      pluginsFor =
+      plugins-json = builtins.fromJSON (builtins.readFile ./plugins.json);
+      plugins-for =
         with lib.asserts;
         ide:
         builtins.map (plugin: plugin.name) (
@@ -59,7 +63,7 @@ in
             plugin:
             (
               # Plugin has to not be broken
-              (!builtins.elem plugin.name brokenPlugins)
+              (!builtins.elem plugin.name broken-plugins)
               # IDE has to be compatible
               && (builtins.elem ide.pname plugin.compatible)
               # Assert: The build number needs to be included (if marked compatible)
@@ -67,12 +71,63 @@ in
               # The plugin has to exist for the build
               && (plugin.builds.${ide.buildNumber} != null)
             )
-          ) (builtins.attrValues pluginsJson.plugins)
+          ) (builtins.attrValues plugins-json.plugins)
         );
-      modify-ide = ide: jetbrains.plugins.addPlugins ide (pluginsFor ide);
+      modify-ide = ide: jetbrains.plugins.addPlugins ide (plugins-for ide);
     in
     symlinkJoin {
       name = "jetbrains-test-plugins-all";
-      paths = (map modify-ide ideNames);
+      paths = (map modify-ide ides);
     };
+
+  # This test builds the IDEs with some plugins and checks that they can be discovered by the IDE.
+  # Test always succeeds on IDEs that the tested plugins don't support.
+  stored-correctly =
+    let
+      plugins-json = builtins.fromJSON (builtins.readFile ./plugins.json);
+      plugin-ids = [
+        # This is a "normal plugin", it's output must be linked into /${pname}/plugins.
+        "8607" # nixidea
+        # This is a plugin where the output contains a single JAR file. This JAR file needs to be linked directly in /${pname}/plugins.
+        "7425" # wakatime
+      ];
+      check-if-supported =
+        ide:
+        builtins.all (
+          plugin:
+          (builtins.elem ide.pname plugins-json.plugins.${plugin}.compatible)
+          && (plugins-json.plugins.${plugin}.builds.${ide.buildNumber} != null)
+        ) plugin-ids;
+      modify-ide = ide: jetbrains.plugins.addPlugins ide plugin-ids;
+    in
+    runCommand "test-jetbrains-plugins-stored-correctly"
+      {
+        idePaths = (map modify-ide (builtins.filter check-if-supported ides));
+      }
+      # TODO: instead of globbing using $ide/*/plugins we could probably somehow get the package name here properly.
+      ''
+        set -e
+        exec &> >(tee -a "$out")
+
+        IFS=' ' read -ra ideArray <<< "$idePaths"
+        for ide in "''${ideArray[@]}"; do
+          echo "processing $ide"
+          
+          echo "> ensure normal plugin is available"
+          (
+            set -x
+            find -L $ide/*/plugins -type f -iname 'NixIDEA-*.jar' | grep .
+          )
+
+          echo "> ensure single JAR file plugin is available"
+          (
+            set -x
+            PATH_TO_LINK=$(find $ide/*/plugins -maxdepth 1 -type l -iname '*wakatime.jar' | grep .)
+            test -f $(readlink $PATH_TO_LINK)
+          )
+          echo ""
+        done
+
+        echo "test done! ok!"
+      '';
 }
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 1a0298aaadd0..1fe201860e18 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -5,9 +5,9 @@ The jdk is in `pkgs/development/compilers/jetbrains-jdk`.
 - To test the build process of every IDE (as well as the process for adding plugins), build `jetbrains.plugins.tests.empty`.
 - To test the build process with all plugins\* supported by all IDEs, build `jetbrains.plugins.tests.all`.
 - To test only plugins for a specific IDE\*, build `jetbrains.ide-name.tests.plugins.all`.
-- To test that plugins are correctly stored in the plugins directory run the NixOS test `nixosTests.jetbrains.plugins-available`.
+- To test that plugins are correctly stored in the plugins directory, build `jetbrains.plugins.tests.stored-correctly`.
 
-\*: Plugins marked as broken in nixpkgs are skipped: When updating/fixing plugins, please check the `brokenPlugins` in `plugins/tests.nix` and update it if needed.
+\*: Plugins marked as broken in nixpkgs are skipped: When updating/fixing plugins, please check the `broken-plugins` in `plugins/tests.nix` and update it if needed.
 
 ## How to use plugins:
  - Get the ide you want and call `jetbrains.plugins.addPlugins` with a list of plugins you want to add.
