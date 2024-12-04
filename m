From: "Manuel Mendez" <github@i.m.mmlb.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flent: Convert to unittestCheckHook
Date: Wed, 04 Dec 2024 02:55:35 +0000
Message-ID: <361633.patch.57fc5be4a616@nixpkgs.nixlore.dev>
In-Reply-To: <361633@nixpkgs.nixlore.dev>
References: <361633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361633/commits/57fc5be4a6160024d1c88581e71ca72857ed5c4b
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've figured out a way to use native qt virtual screen instead of
xvfb-run which integrates better with our python tooling.

Needed to add `badPlatforms = darwin` because in theory flent works on
darwin machines but tests aren't passing. This is only showing up now
because xvfb-run was limiting flent to linux for us before.
---
 pkgs/by-name/fl/flent/package.nix | 25 ++++++-------------------
 1 file changed, 6 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
index 5e78f6923f30..b585dc0aa8d6 100644
--- a/pkgs/by-name/fl/flent/package.nix
+++ b/pkgs/by-name/fl/flent/package.nix
@@ -4,7 +4,6 @@
   fetchPypi,
   procps,
   qt5,
-  xvfb-run,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "flent";
@@ -25,28 +24,15 @@ python3Packages.buildPythonApplication rec {
     qtpy
   ];
 
-  nativeCheckInputs = [
-    python3Packages.mock
-    xvfb-run
-  ];
-
-  checkPhase = ''
-    runHook preCheck
+  nativeCheckInputs = [ python3Packages.unittestCheckHook ];
 
+  preCheck = ''
     # we want the gui tests to always run
     sed -i 's|self.skip|pass; #&|' unittests/test_gui.py
 
-    export XDG_RUNTIME_DIR=$(mktemp -d)
-    export HOME=$(mktemp -d)
-    cat >test-runner <<EOF
-    #!/bin/sh
-    ${python3Packages.python.interpreter} -m unittest discover
-    EOF
-    chmod +x test-runner
-    wrapQtApp test-runner --prefix PYTHONPATH : $PYTHONPATH
-    xvfb-run -s '-screen 0 800x600x24' ./test-runner
-
-    runHook postCheck
+    # Dummy qt setup for gui tests
+    export QT_PLUGIN_PATH="${qt5.qtbase.bin}/${qt5.qtbase.qtPluginPrefix}"
+    export QT_QPA_PLATFORM=offscreen
   '';
 
   preFixup = ''
@@ -62,5 +48,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [ mmlb ];
     mainProgram = "flent";
+    badPlatforms = lib.platforms.darwin;
   };
 }
