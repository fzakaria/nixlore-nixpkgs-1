From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] cfclient: init at 2023.6
Date: Tue, 24 Oct 2023 12:48:22 +0000
Message-ID: <263132.patch.36d891887787@nixpkgs.nixlore.dev>
In-Reply-To: <263132@nixpkgs.nixlore.dev>
References: <263132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263132/commits/36d891887787233e6bb662aeac7cff64b3e0cf8c
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cfclient/default.nix       | 88 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/cfclient/default.nix

diff --git a/pkgs/development/python-modules/cfclient/default.nix b/pkgs/development/python-modules/cfclient/default.nix
new file mode 100644
index 000000000000..d7aef23413e1
--- /dev/null
+++ b/pkgs/development/python-modules/cfclient/default.nix
@@ -0,0 +1,88 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, pythonOlder
+, cflib
+, appdirs
+, pyzmq
+, pyqtgraph
+, pyyaml
+, numpy
+, vispy
+, pyserial
+, pyqt6
+, pyqt6-sip
+, qasync
+, packaging
+, qtm
+, xorg
+, wrapQtAppsHook
+, pythonRelaxDepsHook
+, qt5
+}:
+
+buildPythonPackage rec {
+  pname = "cfclient";
+  version = "2023.6";
+  format = "setuptools";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "bitcraze";
+    repo = "crazyflie-clients-python";
+    rev = version;
+    hash = "sha256-QQuULICE/RjhZj3GGeFJ0hFrFJJ9FphQndeqWQCf59A=";
+  };
+
+  postPatch = ''
+    echo '{"version": "${version}"}' > src/cfclient/version.json
+  '';
+
+  propagatedBuildInputs = [
+    cflib
+    appdirs
+    pyzmq
+    pyqtgraph
+    pyyaml
+    numpy
+    vispy
+    pyserial
+    pyqt6
+    pyqt6-sip
+    qasync
+    packaging
+    qtm
+    pyqtgraph
+  ];
+
+  buildInputs = [
+    qt5.qtbase
+    xorg.libXinerama
+  ];
+
+  nativeBuildInputs = [
+    wrapQtAppsHook
+    pythonRelaxDepsHook
+  ];
+
+  postFixup = ''
+    wrapQtApp $out/bin/cfclient
+  '';
+
+  pythonRelaxDeps = true;
+
+  dontWrapQtApps = true;
+
+  pythonImportsCheck = [ "cfclient" ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/bitcraze/crazyflie-clients-python";
+    description = "Host applications and library for Crazyflie written in Python";
+    license = licenses.gpl2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ vbruegge stargate01 ];
+    mainProgram = "cfclient";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 09e976c01405..ba4ea9ec29d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17209,6 +17209,8 @@ with pkgs;
 
   cauwugo = callPackage ../development/tools/rust/cauwugo { };
 
+  cfclient = with python3Packages; toPythonApplication cfclient;
+
   crate2nix = callPackage ../development/tools/rust/crate2nix { };
 
   critcmp = callPackage ../development/tools/rust/critcmp { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6579a010000c..e399300221ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1900,6 +1900,10 @@ self: super: with self; {
 
   certvalidator = callPackage ../development/python-modules/certvalidator { };
 
+  cfclient = callPackage ../development/python-modules/cfclient {
+    inherit (pkgs.libsForQt5) wrapQtAppsHook;
+  };
+
   cffi = callPackage ../development/python-modules/cffi { };
 
   cffsubr = callPackage ../development/python-modules/cffsubr { };
