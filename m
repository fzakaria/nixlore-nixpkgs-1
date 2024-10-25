From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flent,http-getter: move to by-name
Date: Fri, 25 Oct 2024 13:29:48 +0000
Message-ID: <351169.patch.1984e1cab9b3@nixpkgs.nixlore.dev>
In-Reply-To: <351169@nixpkgs.nixlore.dev>
References: <351169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351169/commits/1984e1cab9b3838e4fa96d60a2bf82199e0e0151
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/flent/default.nix | 55 -------------------
 .../networking/flent/http-getter.nix          | 24 --------
 pkgs/by-name/fl/flent/package.nix             | 55 +++++++++++++++++++
 pkgs/by-name/ht/http-getter/package.nix       | 24 ++++++++
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 79 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/applications/networking/flent/default.nix
 delete mode 100644 pkgs/applications/networking/flent/http-getter.nix
 create mode 100644 pkgs/by-name/fl/flent/package.nix
 create mode 100644 pkgs/by-name/ht/http-getter/package.nix

diff --git a/pkgs/applications/networking/flent/default.nix b/pkgs/applications/networking/flent/default.nix
deleted file mode 100644
index f2d796b21384..000000000000
--- a/pkgs/applications/networking/flent/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  buildPythonApplication,
-  fetchPypi,
-  procps,
-  python,
-  qt5,
-  xvfb-run,
-}:
-buildPythonApplication rec {
-  pname = "flent";
-  version = "2.1.1";
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-21gd6sPYCZll3Q2O7kucTRhXvc5byXeQr50+1bZVT3M=";
-  };
-
-  buildInputs = [python.pkgs.sphinx];
-  nativeBuildInputs = [qt5.wrapQtAppsHook];
-  propagatedBuildInputs = [
-    procps
-    python.pkgs.matplotlib
-    python.pkgs.pyqt5
-    python.pkgs.qtpy
-  ];
-  nativeCheckInputs = [
-    python.pkgs.mock
-    xvfb-run
-  ];
-
-  checkPhase = ''
-    # we want the gui tests to always run
-    sed -i 's|self.skip|pass; #&|' unittests/test_gui.py
-
-    cat >test-runner <<EOF
-    #!/bin/sh
-    ${python.pythonOnBuildForHost.interpreter} nix_run_setup test
-    EOF
-    chmod +x test-runner
-    wrapQtApp test-runner --prefix PYTHONPATH : $PYTHONPATH
-    xvfb-run -s '-screen 0 800x600x24' ./test-runner
-  '';
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  meta = with lib; {
-    description = "FLExible Network Tester";
-    homepage = "https://flent.org";
-    license = licenses.gpl3;
-
-    maintainers = [maintainers.mmlb];
-  };
-}
diff --git a/pkgs/applications/networking/flent/http-getter.nix b/pkgs/applications/networking/flent/http-getter.nix
deleted file mode 100644
index 5ea07cfe4f9d..000000000000
--- a/pkgs/applications/networking/flent/http-getter.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, cmake, curl, pkg-config }:
-
-stdenv.mkDerivation {
-  pname = "http-getter";
-  version = "unstable-2020-12-08";
-
-  src = fetchFromGitHub {
-    owner = "tohojo";
-    repo = "http-getter";
-    rev = "0b20f08133206aaf225946814ceb6b85ab37e136";
-    sha256 = "0plyqqwfm9bysichda0w3akbdxf6279wd4mx8mda0c4mxd4xy9nl";
-  };
-
-  nativeBuildInputs = [ cmake pkg-config ];
-  buildInputs = [ curl ];
-
-  meta = with lib; {
-    homepage = "https://github.com/tohojo/http-getter";
-    description = "Simple getter for HTTP URLs using cURL";
-    mainProgram = "http-getter";
-    platforms = platforms.unix;
-    license = licenses.gpl3;
-  };
-}
diff --git a/pkgs/by-name/fl/flent/package.nix b/pkgs/by-name/fl/flent/package.nix
new file mode 100644
index 000000000000..f2d796b21384
--- /dev/null
+++ b/pkgs/by-name/fl/flent/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  buildPythonApplication,
+  fetchPypi,
+  procps,
+  python,
+  qt5,
+  xvfb-run,
+}:
+buildPythonApplication rec {
+  pname = "flent";
+  version = "2.1.1";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-21gd6sPYCZll3Q2O7kucTRhXvc5byXeQr50+1bZVT3M=";
+  };
+
+  buildInputs = [python.pkgs.sphinx];
+  nativeBuildInputs = [qt5.wrapQtAppsHook];
+  propagatedBuildInputs = [
+    procps
+    python.pkgs.matplotlib
+    python.pkgs.pyqt5
+    python.pkgs.qtpy
+  ];
+  nativeCheckInputs = [
+    python.pkgs.mock
+    xvfb-run
+  ];
+
+  checkPhase = ''
+    # we want the gui tests to always run
+    sed -i 's|self.skip|pass; #&|' unittests/test_gui.py
+
+    cat >test-runner <<EOF
+    #!/bin/sh
+    ${python.pythonOnBuildForHost.interpreter} nix_run_setup test
+    EOF
+    chmod +x test-runner
+    wrapQtApp test-runner --prefix PYTHONPATH : $PYTHONPATH
+    xvfb-run -s '-screen 0 800x600x24' ./test-runner
+  '';
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = with lib; {
+    description = "FLExible Network Tester";
+    homepage = "https://flent.org";
+    license = licenses.gpl3;
+
+    maintainers = [maintainers.mmlb];
+  };
+}
diff --git a/pkgs/by-name/ht/http-getter/package.nix b/pkgs/by-name/ht/http-getter/package.nix
new file mode 100644
index 000000000000..5ea07cfe4f9d
--- /dev/null
+++ b/pkgs/by-name/ht/http-getter/package.nix
@@ -0,0 +1,24 @@
+{ lib, stdenv, fetchFromGitHub, cmake, curl, pkg-config }:
+
+stdenv.mkDerivation {
+  pname = "http-getter";
+  version = "unstable-2020-12-08";
+
+  src = fetchFromGitHub {
+    owner = "tohojo";
+    repo = "http-getter";
+    rev = "0b20f08133206aaf225946814ceb6b85ab37e136";
+    sha256 = "0plyqqwfm9bysichda0w3akbdxf6279wd4mx8mda0c4mxd4xy9nl";
+  };
+
+  nativeBuildInputs = [ cmake pkg-config ];
+  buildInputs = [ curl ];
+
+  meta = with lib; {
+    homepage = "https://github.com/tohojo/http-getter";
+    description = "Simple getter for HTTP URLs using cURL";
+    mainProgram = "http-getter";
+    platforms = platforms.unix;
+    license = licenses.gpl3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e2687074c61e..3b111adb55c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7506,8 +7506,6 @@ with pkgs;
 
   flashrom = callPackage ../tools/misc/flashrom { };
 
-  flent = python3Packages.callPackage ../applications/networking/flent { };
-
   flexoptix-app = callPackage ../tools/misc/flexoptix-app { };
 
   flpsed = callPackage ../applications/editors/flpsed { };
@@ -8471,8 +8469,6 @@ with pkgs;
 
   http-prompt = callPackage ../tools/networking/http-prompt { };
 
-  http-getter = callPackage ../applications/networking/flent/http-getter.nix { };
-
   httpdump = callPackage ../tools/security/httpdump { };
 
   httpie = with python3Packages; toPythonApplication httpie;
