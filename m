From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] jetbrains: rename pycharm-professional to pycharm, prepare deprecation of pycharm-community
Date: Sun, 01 Jun 2025 16:06:21 +0000
Message-ID: <412971.patch.c73953c7bea2@nixpkgs.nixlore.dev>
In-Reply-To: <412971@nixpkgs.nixlore.dev>
References: <412971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412971/commits/c73953c7bea23f2a01a10975f184df348fe333eb
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/jetbrains/bin/ides.json           |   4 +-
 .../editors/jetbrains/bin/versions.json       |  26 ++--
 .../editors/jetbrains/default.nix             |  58 +++++++--
 .../editors/jetbrains/plugins/default.nix     |   7 +-
 .../editors/jetbrains/plugins/plugins.json    | 122 +++++++++---------
 .../editors/jetbrains/plugins/tests.nix       |  13 +-
 .../jetbrains/plugins/update_plugins.py       |   3 +-
 pkgs/applications/editors/jetbrains/readme.md |   2 +-
 8 files changed, 141 insertions(+), 94 deletions(-)

diff --git a/pkgs/applications/editors/jetbrains/bin/ides.json b/pkgs/applications/editors/jetbrains/bin/ides.json
index 2d5495d68b69..e41e5b60eabf 100644
--- a/pkgs/applications/editors/jetbrains/bin/ides.json
+++ b/pkgs/applications/editors/jetbrains/bin/ides.json
@@ -124,13 +124,13 @@
       "homepage": "https://www.jetbrains.com/pycharm/"
     }
   },
-  "pycharm-professional": {
+  "pycharm": {
     "product": "PyCharm",
     "productShort": "PyCharm",
     "wmClass": "jetbrains-pycharm",
     "meta": {
       "isOpenSource": false,
-      "description": "Paid-for Python IDE from JetBrains",
+      "description": "Python IDE from JetBrains",
       "maintainers": [ "genericnerdyusername", "tymscar" ],
       "longDescription": "Python IDE with complete set of tools for productive development with Python programming language. In addition, the IDE provides high-class capabilities for professional Web development with Django framework and Google App Engine. It has powerful coding assistance, navigation, a lot of refactoring features, tight integration with various Version Control Systems, Unit testing, powerful all-singing all-dancing Debugger and entire customization. PyCharm is developer driven IDE. It was developed with the aim of providing you almost everything you need for your comfortable and productive development!",
       "homepage": "https://www.jetbrains.com/pycharm/"
diff --git a/pkgs/applications/editors/jetbrains/bin/versions.json b/pkgs/applications/editors/jetbrains/bin/versions.json
index 2220a70fe0f6..c9cbfa6ac7eb 100644
--- a/pkgs/applications/editors/jetbrains/bin/versions.json
+++ b/pkgs/applications/editors/jetbrains/bin/versions.json
@@ -89,12 +89,12 @@
       "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.1.tar.gz",
       "build_number": "251.25410.122"
     },
-    "pycharm-professional": {
+    "pycharm": {
       "update-channel": "PyCharm RELEASE",
-      "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.tar.gz",
+      "url-template": "https://download.jetbrains.com/python/pycharm-{version}.tar.gz",
       "version": "2025.1.1",
       "sha256": "b1e8660b1c947f3bb746d0736e1e9c247635fadedb52f230ef5c64862893ad0b",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.1.tar.gz",
+      "url": "https://download.jetbrains.com/python/pycharm-2025.1.1.tar.gz",
       "build_number": "251.25410.122"
     },
     "rider": {
@@ -228,12 +228,12 @@
       "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.1-aarch64.tar.gz",
       "build_number": "251.25410.122"
     },
-    "pycharm-professional": {
+    "pycharm": {
       "update-channel": "PyCharm RELEASE",
-      "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.tar.gz",
+      "url-template": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.tar.gz",
       "version": "2025.1.1",
       "sha256": "3f8f8a3773652ec99ea7a05b55dff41b5683548838f009e5e3d132ea644384d9",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.1-aarch64.tar.gz",
+      "url": "https://download.jetbrains.com/python/pycharm-2025.1.1-aarch64.tar.gz",
       "build_number": "251.25410.122"
     },
     "rider": {
@@ -367,12 +367,12 @@
       "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.1.dmg",
       "build_number": "251.25410.122"
     },
-    "pycharm-professional": {
+    "pycharm": {
       "update-channel": "PyCharm RELEASE",
-      "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}.dmg",
+      "url-template": "https://download.jetbrains.com/python/pycharm-{version}.dmg",
       "version": "2025.1.1",
       "sha256": "cd56a7e1072f4562e2d3ef67e70f227606376572634120170f5689d3b970b570",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.1.dmg",
+      "url": "https://download.jetbrains.com/python/pycharm-2025.1.1.dmg",
       "build_number": "251.25410.122"
     },
     "rider": {
@@ -506,12 +506,12 @@
       "url": "https://download.jetbrains.com/python/pycharm-community-2025.1.1-aarch64.dmg",
       "build_number": "251.25410.122"
     },
-    "pycharm-professional": {
+    "pycharm": {
       "update-channel": "PyCharm RELEASE",
-      "url-template": "https://download.jetbrains.com/python/pycharm-professional-{version}-aarch64.dmg",
+      "url-template": "https://download.jetbrains.com/python/pycharm-{version}-aarch64.dmg",
       "version": "2025.1.1",
       "sha256": "76a97e0d1ca75cbfbcc0acb046154daec1113010c052318077a128ff89fb55a6",
-      "url": "https://download.jetbrains.com/python/pycharm-professional-2025.1.1-aarch64.dmg",
+      "url": "https://download.jetbrains.com/python/pycharm-2025.1.1-aarch64.dmg",
       "build_number": "251.25410.122"
     },
     "rider": {
@@ -555,4 +555,4 @@
       "build_number": "243.22562.371"
     }
   }
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index 71eaaa2e9ba2..8411b173deca 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -1,11 +1,20 @@
 let
   # `ides.json` is handwritten and contains information that doesn't change across updates, like maintainers and other metadata
   # `versions.json` contains everything generated/needed by the update script version numbers, build numbers and tarball hashes
+
+  # TODOs for ./bin/ides.json:
+  # - pycharm-community can be removed once pycharm-src is available.
+  # - pycharm MAYBE can be set to `isOpenSource = true` once we know how to build it.
+  #   - It is however unlikely that the bin version provided by Jetbrains is ACTUALLY open source. As of now it contains propreitary bundled plugins
+  #     at least. Instead we probably need to keep it as `isOpenSource = false` but change the build so that all source builds are always asumed to be OSS.
   ideInfo = builtins.fromJSON (builtins.readFile ./bin/ides.json);
+  # TODOs for ./bin/versions.json:
+  # - pycharm-community can be removed once pycharm-src is available.
   versions = builtins.fromJSON (builtins.readFile ./bin/versions.json);
 in
 
 {
+  config,
   lib,
   stdenv,
   callPackage,
@@ -155,6 +164,20 @@ let
       }
     );
 
+  # TODO: These should be moved down again once we throw instead of warn in the deprecated aliases
+
+  pycharm-bin = buildPycharm {
+    pname = "pycharm";
+    extraBuildInputs = [ musl ];
+  };
+  # TODO: To be defined once Jetbrains provides PyCharm source builds.
+  #pycharm-src = buildPycharm {
+  #  pname = "pycharm";
+  #  extraBuildInputs = [ musl ];
+  #  fromSource = true;
+  #};
+  # TODO - see above, should then be: pycharm = if stdenv.hostPlatform.isDarwin then pycharm-bin else pycharm-src;
+  pycharm = pycharm-bin;
 in
 rec {
   # Sorted alphabetically
@@ -304,21 +327,28 @@ rec {
     ];
   };
 
-  pycharm-community-bin = buildPycharm { pname = "pycharm-community"; };
+  inherit pycharm pycharm-bin; # TODO: Add pycharm-src once Jetbrains provides way to build PyCharm from source.
 
-  pycharm-community-src = buildPycharm {
-    pname = "pycharm-community";
-    fromSource = true;
-  };
+  # TODO: Replace with alias (see bottom) once pycharm-src is available.
+  pycharm-community-bin =
+    lib.warnOnInstantiate
+      "PyCharm has been unified into a single product and PyCharm Community has been discontinued. This package will be replaced with jetbrains.pycharm-bin soon, once Jetbrains provides a way to build PyCharm from source. Until then updates may not be provided and plugins from nixpkgs may not work. You can use `jetbrains.pycharm-bin` in the meantime."
+      (buildPycharm {
+        pname = "pycharm-community";
+      });
+
+  # TODO: Replace with alias (see bottom) once pycharm-src is available.
+  pycharm-community-src =
+    lib.warnOnInstantiate
+      "PyCharm has been unified into a single product and PyCharm Community has been discontinued. This package will be replaced with jetbrains.pycharm-src soon, once Jetbrains provides a way to build PyCharm from source. Until then updates may not be provided and plugins from nixpkgs may not work. You can use `jetbrains.pycharm-bin` in the meantime."
+      (buildPycharm {
+        pname = "pycharm-community";
+        fromSource = true;
+      });
 
   pycharm-community =
     if stdenv.hostPlatform.isDarwin then pycharm-community-bin else pycharm-community-src;
 
-  pycharm-professional = buildPycharm {
-    pname = "pycharm-professional";
-    extraBuildInputs = [ musl ];
-  };
-
   rider =
     (mkJetBrainsProduct {
       pname = "rider";
@@ -431,3 +461,11 @@ rec {
   };
 
 }
+// lib.optionalAttrs config.allowAliases {
+  # PyCharm Community is discontinued and PyCharm Professional renamed to PyCharm - Added 2025-06-01
+  # TODO: Enable once Jetbrains provides a way to build PyCharm from source.
+  #pycharm-community = lib.warnOnInstantiate "PyCharm has been unified into a single product and PyCharm Community has been discontinued. This deprecated alias now provides the new PyCharm (formerly Professional), you may be asked to migrate your settings. Please use jetbrains.pycharm instead. On Linux you can for now still build PyCharm Community from source using jetbrains.pycharm-community-src." pycharm;
+  #pycharm-community-bin = lib.warnOnInstantiate "PyCharm has been unified into a single product and PyCharm Community has been discontinued. This deprecated alias now provides the new PyCharm (formerly Professional), you may be asked to migrate your settings. Please use jetbrains.pycharm-bin instead." pycharm-bin;
+  #pycharm-community-src = lib.warnOnInstantiate "PyCharm has been unified into a single product and PyCharm Community has been discontinued. This deprecated alias now provides the new PyCharm (formerly Professional), you may be asked to migrate your settings. Please use jetbrains.pycharm-src instead." pycharm-src;
+  pycharm-professional = lib.warnOnInstantiate "PyCharm has been unified into a single product and PyCharm Professional has been renamed. Please use jetbrains.pycharm-bin instead." pycharm-bin;
+}
diff --git a/pkgs/applications/editors/jetbrains/plugins/default.nix b/pkgs/applications/editors/jetbrains/plugins/default.nix
index 6a369768fd1d..1e90de1f878f 100644
--- a/pkgs/applications/editors/jetbrains/plugins/default.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/default.nix
@@ -45,7 +45,12 @@ let
 
   selectFile =
     id: ide: build:
-    if !builtins.elem ide pluginsJson.plugins."${id}".compatible then
+    let
+      # Allow all PyCharm plugins for PyCharm Community - TODO: Remove this special case once PyCharm Community is removed
+      pycharmCommunityCheck =
+        id != "pycharm-community" || builtins.elem ide pluginsJson.plugins.pycharm.compatible;
+    in
+    if !pycharmCommunityCheck && !builtins.elem ide pluginsJson.plugins."${id}".compatible then
       throw "Plugin with id ${id} does not support IDE ${ide}"
     else if !pluginsJson.plugins."${id}".builds ? "${build}" then
       throw "Jetbrains IDEs with build ${build} are not in nixpkgs. Try update_plugins.py with --with-build?"
diff --git a/pkgs/applications/editors/jetbrains/plugins/plugins.json b/pkgs/applications/editors/jetbrains/plugins/plugins.json
index a34e9ccd6cc4..f6b2d6c26404 100644
--- a/pkgs/applications/editors/jetbrains/plugins/plugins.json
+++ b/pkgs/applications/editors/jetbrains/plugins/plugins.json
@@ -9,7 +9,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -60,7 +60,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -91,7 +91,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -122,7 +122,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -153,7 +153,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -184,7 +184,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -215,7 +215,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -246,7 +246,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -288,7 +288,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -339,7 +339,7 @@
         "goland",
         "idea-community",
         "idea-ultimate",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "rust-rover",
         "webstorm"
@@ -366,7 +366,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -397,7 +397,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -428,7 +428,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -459,7 +459,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -490,7 +490,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -521,7 +521,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "webstorm"
@@ -550,7 +550,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "webstorm"
@@ -579,7 +579,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -621,7 +621,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -652,7 +652,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -683,7 +683,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -714,7 +714,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -756,7 +756,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -787,7 +787,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -818,7 +818,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -849,7 +849,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -880,7 +880,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -911,7 +911,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -942,7 +942,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -972,7 +972,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1002,7 +1002,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1033,7 +1033,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1073,7 +1073,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1104,7 +1104,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1135,7 +1135,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1166,7 +1166,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1197,7 +1197,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1228,7 +1228,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1259,7 +1259,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1290,7 +1290,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1321,7 +1321,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1352,7 +1352,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1383,7 +1383,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1414,7 +1414,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1445,7 +1445,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1476,7 +1476,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1507,7 +1507,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1538,7 +1538,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1569,7 +1569,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1600,7 +1600,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1631,7 +1631,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1662,7 +1662,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1729,7 +1729,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1760,7 +1760,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1791,7 +1791,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1822,7 +1822,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1853,7 +1853,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1884,7 +1884,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1915,7 +1915,7 @@
         "idea-ultimate",
         "mps",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -1970,7 +1970,7 @@
         "idea-community",
         "idea-ultimate",
         "phpstorm",
-        "pycharm-professional",
+        "pycharm",
         "rider",
         "ruby-mine",
         "rust-rover",
@@ -2086,4 +2086,4 @@
     "https://plugins.jetbrains.com/files/9792/633158/Key_Promoter_X-2024.2.2.zip": "sha256-Mzmmq0RzMKZeKfBSo7FHvzeEtPGIrwqEDLAONQEsR1M=",
     "https://plugins.jetbrains.com/files/9836/681714/intellij-randomness-3.3.6-signed.zip": "sha256-ArwC2HO2cHlTcFKXQBuKzZTuOiiIDEc/SGDsDQUCZmI="
   }
-}
+}
\ No newline at end of file
diff --git a/pkgs/applications/editors/jetbrains/plugins/tests.nix b/pkgs/applications/editors/jetbrains/plugins/tests.nix
index bb182e599cac..291ca6c61a73 100644
--- a/pkgs/applications/editors/jetbrains/plugins/tests.nix
+++ b/pkgs/applications/editors/jetbrains/plugins/tests.nix
@@ -29,9 +29,9 @@ let
         idea-ultimate
         mps
         phpstorm
-        pycharm-community-src
-        pycharm-community-bin
-        pycharm-professional
+        pycharm-community-bin # TODO: Should be removed later
+        pycharm-community-src # TODO: Should be replaced with pycharm-src once available
+        pycharm-bin
         rider
         ruby-mine
         rust-rover
@@ -63,11 +63,16 @@ in
         builtins.map (plugin: plugin.name) (
           builtins.filter (
             plugin:
+            let
+              # Allow all PyCharm plugins for PyCharm Community - TODO: Remove this special case once PyCharm Community is removed
+              pycharmCommunityCheck =
+                ide.pname == "pycharm-community" && builtins.elem "pycharm" plugin.compatible;
+            in
             (
               # Plugin has to not be broken
               (!builtins.elem plugin.name broken-plugins)
               # IDE has to be compatible
-              && (builtins.elem ide.pname plugin.compatible)
+              && (pycharmCommunityCheck || builtins.elem ide.pname plugin.compatible)
               # Assert: The build number needs to be included (if marked compatible)
               && (assertMsg (builtins.elem ide.buildNumber (builtins.attrNames plugin.builds)) "For plugin ${plugin.name} no entry for IDE build ${ide.buildNumber} is defined, even though ${ide.pname} is on that build.")
               # The plugin has to exist for the build
diff --git a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
index c2a132cd07b0..73e3b2a697de 100755
--- a/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
+++ b/pkgs/applications/editors/jetbrains/plugins/update_plugins.py
@@ -33,8 +33,7 @@ FRIENDLY_TO_PLUGIN = {
     "idea-ultimate": "IDEA",
     "mps": "MPS",
     "phpstorm": "PHPSTORM",
-    "pycharm-community": "PYCHARM_COMMUNITY",
-    "pycharm-professional": "PYCHARM",
+    "pycharm": "PYCHARM",
     "rider": "RIDER",
     "ruby-mine": "RUBYMINE",
     "rust-rover": "RUST",
diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
index 1fe201860e18..d1b8cf2ee885 100644
--- a/pkgs/applications/editors/jetbrains/readme.md
+++ b/pkgs/applications/editors/jetbrains/readme.md
@@ -12,7 +12,7 @@ The jdk is in `pkgs/development/compilers/jetbrains-jdk`.
 ## How to use plugins:
  - Get the ide you want and call `jetbrains.plugins.addPlugins` with a list of plugins you want to add.
  - The list of plugins can be a list of ids or names (as in `plugins/plugins.json`)
- - Example: `jetbrains.plugins.addPlugins jetbrains.pycharm-professional [ "nixidea" ]`
+ - Example: `jetbrains.plugins.addPlugins jetbrains.pycharm [ "nixidea" ]`
  - The list can also contain drvs giving the directory contents of the plugin (this is how you use a plugin not added to nixpkgs) or a single `.jar` (executable). For an example, look at the implementation of `fetchPluginSrc` in `plugins/default.nix`.
 
 ### How to add a new plugin to nixpkgs
