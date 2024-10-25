From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] flent: 2.1.1 -> 2.2.0
Date: Fri, 25 Oct 2024 13:29:50 +0000
Message-ID: <351169.patch.254ddffa98fe@nixpkgs.nixlore.dev>
In-Reply-To: <351169@nixpkgs.nixlore.dev>
References: <351169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351169/commits/254ddffa98fe46d00ef6a98ad0b3c7db24d45ce5
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flent/package.nix | 47 +++++++++++++++++++------------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
index a94971aa91d0..5e78f6923f30 100644
--- a/pkgs/by-name/fl/flent/package.nix
+++ b/pkgs/by-name/fl/flent/package.nix
@@ -1,55 +1,66 @@
 {
   lib,
-  buildPythonApplication,
+  python3Packages,
   fetchPypi,
   procps,
-  python,
   qt5,
   xvfb-run,
 }:
-buildPythonApplication rec {
+python3Packages.buildPythonApplication rec {
   pname = "flent";
-  version = "2.1.1";
+  version = "2.2.0";
+
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-21gd6sPYCZll3Q2O7kucTRhXvc5byXeQr50+1bZVT3M=";
+    hash = "sha256-BPwh3oWIY1YEI+ecgi9AUiX4Ka/Y5dYikwmfvvNB+eg=";
   };
 
-  buildInputs = [ python.pkgs.sphinx ];
+  build-system = [ python3Packages.sphinx ];
+
   nativeBuildInputs = [ qt5.wrapQtAppsHook ];
-  propagatedBuildInputs = [
-    procps
-    python.pkgs.matplotlib
-    python.pkgs.pyqt5
-    python.pkgs.qtpy
+
+  dependencies = with python3Packages; [
+    matplotlib
+    pyqt5
+    qtpy
   ];
+
   nativeCheckInputs = [
-    python.pkgs.mock
+    python3Packages.mock
     xvfb-run
   ];
 
   checkPhase = ''
+    runHook preCheck
+
     # we want the gui tests to always run
     sed -i 's|self.skip|pass; #&|' unittests/test_gui.py
 
+    export XDG_RUNTIME_DIR=$(mktemp -d)
+    export HOME=$(mktemp -d)
     cat >test-runner <<EOF
     #!/bin/sh
-    ${python.pythonOnBuildForHost.interpreter} nix_run_setup test
+    ${python3Packages.python.interpreter} -m unittest discover
     EOF
     chmod +x test-runner
     wrapQtApp test-runner --prefix PYTHONPATH : $PYTHONPATH
     xvfb-run -s '-screen 0 800x600x24' ./test-runner
+
+    runHook postCheck
   '';
 
   preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(
+      "''${qtWrapperArgs[@]}"
+      --prefix PATH : ${lib.makeBinPath [ procps ]}
+    )
   '';
 
-  meta = with lib; {
+  meta = {
     description = "FLExible Network Tester";
     homepage = "https://flent.org";
-    license = licenses.gpl3;
-
-    maintainers = [ maintainers.mmlb ];
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ mmlb ];
+    mainProgram = "flent";
   };
 }
