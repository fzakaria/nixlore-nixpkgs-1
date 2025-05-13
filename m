From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opensnitch-ui: modernize, adopt
Date: Tue, 13 May 2025 19:21:47 +0000
Message-ID: <406829.patch.560b55950ea6@nixpkgs.nixlore.dev>
In-Reply-To: <406829@nixpkgs.nixlore.dev>
References: <406829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406829/commits/560b55950ea6f693a1b660e5610f2c6167314c2c
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensnitch-ui/package.nix | 43 +++++++++--------------
 1 file changed, 17 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/op/opensnitch-ui/package.nix b/pkgs/by-name/op/opensnitch-ui/package.nix
index fe9b4584ad78..1d50cffd70f2 100644
--- a/pkgs/by-name/op/opensnitch-ui/package.nix
+++ b/pkgs/by-name/op/opensnitch-ui/package.nix
@@ -1,29 +1,23 @@
 {
-  python311Packages,
-  fetchFromGitHub,
-  nix-update-script,
+  python3Packages,
   qt5,
   lib,
+  opensnitch,
 }:
 
-python311Packages.buildPythonApplication rec {
+python3Packages.buildPythonApplication {
   pname = "opensnitch-ui";
-  version = "1.6.9";
 
-  src = fetchFromGitHub {
-    owner = "evilsocket";
-    repo = "opensnitch";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-c+VAlm32/NXvUr5i0AY/zuTrFIQLtPxNNeSiQTMoJAY=";
-  };
+  inherit (opensnitch) src version;
+  sourceRoot = "${opensnitch.src.name}/ui";
 
   postPatch = ''
-    substituteInPlace ui/opensnitch/utils/__init__.py \
-      --replace /usr/lib/python3/dist-packages/data ${python311Packages.pyasn}/${python311Packages.python.sitePackages}/pyasn/data
+    substituteInPlace opensnitch/utils/__init__.py \
+      --replace-fail /usr/lib/python3/dist-packages/data ${python3Packages.pyasn}/${python3Packages.python.sitePackages}/pyasn/data
   '';
 
   nativeBuildInputs = [
-    python311Packages.pyqt5
+    python3Packages.pyqt5
     qt5.wrapQtAppsHook
   ];
 
@@ -31,7 +25,7 @@ python311Packages.buildPythonApplication rec {
     qt5.qtwayland
   ];
 
-  propagatedBuildInputs = with python311Packages; [
+  dependencies = with python3Packages; [
     grpcio-tools
     notify2
     packaging
@@ -50,16 +44,12 @@ python311Packages.buildPythonApplication rec {
     sed -i 's/^import ui_pb2/from . import ui_pb2/' opensnitch/ui_pb2*
   '';
 
-  preConfigure = ''
-    cd ui
-  '';
-
   preCheck = ''
     export PYTHONPATH=opensnitch:$PYTHONPATH
   '';
 
   postInstall = ''
-    mv $out/${python311Packages.python.sitePackages}/usr/* $out/
+    mv $out/${python3Packages.python.sitePackages}/usr/* $out/
   '';
 
   dontWrapQtApps = true;
@@ -68,14 +58,15 @@ python311Packages.buildPythonApplication rec {
   # All tests are sandbox-incompatible and disabled for now
   doCheck = false;
 
-  passthru.updateScript = nix-update-script { };
-
-  meta = with lib; {
+  meta = {
     description = "Application firewall";
     mainProgram = "opensnitch-ui";
     homepage = "https://github.com/evilsocket/opensnitch/wiki";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ onny ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [
+      onny
+      grimmauld
+    ];
+    platforms = lib.platforms.linux;
   };
 }
