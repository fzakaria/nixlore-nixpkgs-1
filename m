From: "noiioiu" <noiioiu@cocaine.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] python3Packages.snappy: init at 3.2
Date: Fri, 23 May 2025 00:13:27 +0000
Message-ID: <409968.patch.a53f10aacca9@nixpkgs.nixlore.dev>
In-Reply-To: <409968@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968/commits/a53f10aacca9db06bae45a25df9b0020763527b4
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/snappy/default.nix         | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/snappy/default.nix

diff --git a/pkgs/development/python-modules/snappy/default.nix b/pkgs/development/python-modules/snappy/default.nix
new file mode 100644
index 000000000000..567a22a66126
--- /dev/null
+++ b/pkgs/development/python-modules/snappy/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  cython,
+  snappy-15-knots,
+  cypari,
+  fxrays,
+  ipython,
+  low-index,
+  packaging,
+  pickleshare,
+  plink,
+  pypng,
+  pyx,
+  spherogram,
+  tkinter-gl,
+  libGL,
+  libX11,
+  include15CrossingKnots ? true,
+}:
+
+buildPythonPackage rec {
+  pname = "snappy";
+  version = "3.2";
+
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "3-manifolds";
+    repo = "SnapPy";
+    tag = "${version}_as_released";
+    hash = "sha256:0njfy1q0s5wx5hhllgibqvdgjp1asfhx72dz61rbxc234nxz20r3";
+  };
+
+  build-system = [
+    setuptools
+    cython
+  ];
+
+  buildInputs = [
+    libGL
+    libX11
+  ];
+
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace "/usr/include/GL" "${libGL.dev}/include/GL"
+  '';
+
+  preBuild = ''
+    export SNAPPY_ALWAYS_BUILD_CYOPENGL="True"
+    export NIX_CFLAGS_COMPILE="-I${libGL.dev}/include -I${libX11.dev}/include"
+  '';
+
+  postInstall = ''
+    cp -r $PWD/freedesktop/share $out/
+    substituteInPlace $out/share/applications/snappy.desktop \
+      --replace "Exec=/usr/bin/env python3 -m snappy.app" "Exec=$out/bin/SnapPy"
+  '';
+
+  dependencies = [
+    cypari
+    fxrays
+    ipython
+    low-index
+    packaging
+    pickleshare
+    plink
+    pypng
+    pyx
+    spherogram
+    tkinter-gl
+  ] ++ lib.optionals include15CrossingKnots [ snappy-15-knots ];
+
+  pythonImportsCheck = [ "snappy" ];
+
+  meta = with lib; {
+    description = "A program for studying the topology and geometry of 3-manifolds, with a focus on hyperbolic structures.";
+    homepage = "https://snappy.computop.org";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ noiioiu ];
+    platforms = with platforms; linux;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 75d6efd260d9..db54fd9f4b0b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16192,6 +16192,8 @@ self: super: with self; {
 
   snapcast = callPackage ../development/python-modules/snapcast { };
 
+  snappy = callPackage ../development/python-modules/snappy { };
+
   snappy-15-knots = callPackage ../development/python-modules/snappy-15-knots { };
 
   snappy-manifolds = callPackage ../development/python-modules/snappy-manifolds { };
