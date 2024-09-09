From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamdeck-ui: 4.1.2 -> 4.1.3
Date: Mon, 09 Sep 2024 19:28:50 +0000
Message-ID: <340849.patch.acf24f6d38b6@nixpkgs.nixlore.dev>
In-Reply-To: <340849@nixpkgs.nixlore.dev>
References: <340849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340849/commits/acf24f6d38b6eb2e1fe80d3361875c582df60e44
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/streamdeck-linux-gui/streamdeck-linux-gui/compare/v4.1.2...v4.1.3

Changelog: https://github.com/streamdeck-linux-gui/streamdeck-linux-gui/releases/tag/v4.1.3
---
 pkgs/by-name/st/streamdeck-ui/package.nix | 30 +++++++++--------------
 1 file changed, 12 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/st/streamdeck-ui/package.nix b/pkgs/by-name/st/streamdeck-ui/package.nix
index 1549d2c6e1c9..9f68a707bfca 100644
--- a/pkgs/by-name/st/streamdeck-ui/package.nix
+++ b/pkgs/by-name/st/streamdeck-ui/package.nix
@@ -11,35 +11,28 @@
   xvfb-run,
 }:
 
-let
-  # There are breaking changes between 6 and 7
-  importlib-metadata_6 = python3Packages.importlib-metadata.overrideAttrs (_: rec {
-    version = "6.9.0";
-    src = fetchPypi {
-      pname = "importlib_metadata";
-      inherit version;
-      hash = "sha256-6Ky1I8M1qRgiZ04Um0bAOZ7E0yjE0fbknCc9pf8CAbk=";
-    };
-  });
-in
-
 python3Packages.buildPythonApplication rec {
   pname = "streamdeck-ui";
-  version = "4.1.2";
+  version = "4.1.3";
+  pyproject = true;
 
   src = fetchFromGitHub {
     repo = "streamdeck-linux-gui";
     owner = "streamdeck-linux-gui";
     rev = "v${version}";
-    hash = "sha256-CSsFPGnKVQUCND6YOA9kfO41KS85C57YL9LcrWlQRKo=";
+    hash = "sha256-KpsW3EycYRYU5YOg7NNGv5eeZbS9MAikj0Ke2ybPzAU=";
   };
 
-  format = "pyproject";
+  pythonRelaxDeps = [
+    "importlib-metadata"
+    "pillow"
+  ];
 
-  pythonRelaxDeps = [ "pillow" ];
+  build-system = [
+    python3Packages.poetry-core
+  ];
 
   nativeBuildInputs = [
-    python3Packages.poetry-core
     copyDesktopItems
     qt6.wrapQtAppsHook
     wrapGAppsHook3
@@ -56,7 +49,7 @@ python3Packages.buildPythonApplication rec {
       pyside6
       streamdeck
       xlib
-      importlib-metadata_6
+      importlib-metadata
       evdev
     ]
     ++ lib.optionals stdenv.isLinux [ qt6.qtwayland ];
@@ -128,6 +121,7 @@ python3Packages.buildPythonApplication rec {
   ];
 
   meta = {
+    changelog = "https://github.com/streamdeck-linux-gui/streamdeck-linux-gui/releases/tag/v${version}";
     description = "Linux compatible UI for the Elgato Stream Deck";
     downloadPage = "https://github.com/streamdeck-linux-gui/streamdeck-linux-gui/";
     homepage = "https://streamdeck-linux-gui.github.io/streamdeck-linux-gui/";
