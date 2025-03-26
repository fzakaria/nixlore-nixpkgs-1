From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/22] python313Packages.kicadcliwrapper: 1.0.4 -> 1.10
Date: Wed, 26 Mar 2025 01:31:24 +0000
Message-ID: <393261.patch.7eea5b3b944b@nixpkgs.nixlore.dev>
In-Reply-To: <393261@nixpkgs.nixlore.dev>
References: <393261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393261/commits/7eea5b3b944bec62158a9b07d05276ab3ce0f424
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:https://github.com/atopile/kicadcliwrapper/releases/tag/v1.1.0
---
 .../kicadcliwrapper/default.nix               | 31 ++++++++++++-------
 1 file changed, 20 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/kicadcliwrapper/default.nix b/pkgs/development/python-modules/kicadcliwrapper/default.nix
index 9135e8ee1851..b58282ed5ec1 100644
--- a/pkgs/development/python-modules/kicadcliwrapper/default.nix
+++ b/pkgs/development/python-modules/kicadcliwrapper/default.nix
@@ -2,29 +2,29 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  poetry-core,
+  hatchling,
+  hatch-vcs,
   typing-extensions,
+  pytestCheckHook,
+  kicad,
 }:
 
 buildPythonPackage rec {
   pname = "kicadcliwrapper";
-  version = "1.0.4";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "atopile";
     repo = "kicadcliwrapper";
     tag = "v${version}";
-    hash = "sha256-S1Sd3TgLUIT1TcG8WbEgHgUqIcXvzVdvfwrPnpaK7/g=";
+    hash = "sha256-D9uvNwNLi9zz/TW+uAOXve/JFjeol1IbZSeunFWCEZA=";
   };
 
-  # this script is used the generated the bindings
-  # and is intended for development.
-  preCheck = ''
-    rm src/kicadcliwrapper/main.py
-  '';
-
-  build-system = [ poetry-core ];
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
 
   dependencies = [ typing-extensions ];
 
@@ -35,7 +35,16 @@ buildPythonPackage rec {
     "kicadcliwrapper.lib"
   ];
 
-  doCheck = false; # no tests
+  # this script is used to generate the bindings
+  # and is intended for development.
+  preCheck = ''
+    rm src/kicadcliwrapper/main.py
+  '';
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    kicad
+  ];
 
   meta = {
     description = "Strongly typed, auto-generated bindings for KiCAD's CLI";
