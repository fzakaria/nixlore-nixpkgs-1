From: "Isidor Zeuner" <nix@quidecco.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python.pkgs.nmslib: init at 2.1.2
Date: Sun, 28 Jan 2024 08:41:46 +0000
Message-ID: <284467.patch.aa31894e5628@nixpkgs.nixlore.dev>
In-Reply-To: <284467@nixpkgs.nixlore.dev>
References: <284467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284467/commits/aa31894e562847739bd8acad09c301ddf46de972
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nmslib/default.nix         | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/nmslib/default.nix

diff --git a/pkgs/development/python-modules/nmslib/default.nix b/pkgs/development/python-modules/nmslib/default.nix
new file mode 100644
index 000000000000..0febfd683397
--- /dev/null
+++ b/pkgs/development/python-modules/nmslib/default.nix
@@ -0,0 +1,49 @@
+{ lib
+, fetchPypi
+, buildPythonPackage
+, numpy
+, psutil
+, pybind11
+}:
+
+buildPythonPackage rec {
+  pname = "nmslib";
+  version = "2.1.2";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "fixed-install-nmslib";
+    hash = "sha256-RYTI79skdpHeHyOvopuL8TcT29kZK2jzf3sQpB3Rigs=";
+  };
+
+  postPatch = ''
+    substituteInPlace PKG-INFO setup.py \
+      --replace fixed-install-nmslib ${pname}
+    mv fixed_install_nmslib.egg-info ${pname}.egg-info
+    cd ${pname}.egg-info
+    substituteInPlace PKG-INFO \
+      --replace fixed-install-nmslib ${pname}
+    substituteInPlace SOURCES.txt \
+      --replace fixed_install_nmslib ${pname}
+    cd ..
+  '';
+
+  propagatedBuildInputs = [
+    numpy
+    psutil
+  ];
+
+  nativeCheckInputs = [
+    pybind11
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/nmslib/nmslib";
+    license = licenses.asl20;
+    description = ''
+      an efficient cross-platform similarity search library
+      and a toolkit for evaluation of similarity search methods
+    '';
+    maintainers = [ maintainers.gm6k ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 00bf747cdebe..cd081688c27c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8373,6 +8373,8 @@ self: super: with self; {
 
   nmapthon2 = callPackage ../development/python-modules/nmapthon2 { };
 
+  nmslib = callPackage ../development/python-modules/nmslib { };
+
   amaranth-boards = callPackage ../development/python-modules/amaranth-boards { };
 
   amaranth = callPackage ../development/python-modules/amaranth { };
