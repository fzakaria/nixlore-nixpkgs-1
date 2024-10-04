From: "Christoph Honal" <christoph.honal@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] cfclient: init at 2023.6
Date: Fri, 04 Oct 2024 11:50:57 +0000
Message-ID: <346413.patch.cb71b32fe963@nixpkgs.nixlore.dev>
In-Reply-To: <346413@nixpkgs.nixlore.dev>
References: <346413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346413/commits/cb71b32fe9630970a803384cada74ba18d9f438b
X-GitHub-Login: vBruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cfclient/default.nix       | 92 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  4 +
 3 files changed, 98 insertions(+)
 create mode 100644 pkgs/development/python-modules/cfclient/default.nix

diff --git a/pkgs/development/python-modules/cfclient/default.nix b/pkgs/development/python-modules/cfclient/default.nix
new file mode 100644
index 000000000000..6686fcc28440
--- /dev/null
+++ b/pkgs/development/python-modules/cfclient/default.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  cflib,
+  appdirs,
+  pyzmq,
+  pyqtgraph,
+  pyyaml,
+  numpy,
+  vispy,
+  pyserial,
+  pyqt6,
+  pyqt6-sip,
+  qasync,
+  packaging,
+  qtm,
+  xorg,
+  wrapQtAppsHook,
+  pythonRelaxDepsHook,
+  qt5,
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
+    maintainers = with maintainers; [
+      vbruegge
+      stargate01
+    ];
+    mainProgram = "cfclient";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15d61c44a95e..44520e167b63 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7139,6 +7139,8 @@ with pkgs;
     zig = buildPackages.zig_0_12;
   };
 
+  cfclient = with python3Packages; toPythonApplication cfclient;
+
   opensmalltalk-vm = callPackage ../development/compilers/opensmalltalk-vm { };
 
   opensycl = darwin.apple_sdk_11_0.callPackage ../development/compilers/opensycl { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1658605f91e4..8aaafc0d874b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2160,6 +2160,10 @@ self: super: with self; {
 
   cf-xarray = callPackage ../development/python-modules/cf-xarray { };
 
+  cfclient = callPackage ../development/python-modules/cfclient {
+    inherit (pkgs.libsForQt5) wrapQtAppsHook;
+  };
+
   cffconvert = callPackage ../development/python-modules/cffconvert { };
 
   cffi = callPackage ../development/python-modules/cffi { };
