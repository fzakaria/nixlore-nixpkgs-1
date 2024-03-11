From: "Florian Agbuya" <fa@m-labs.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pylablib: init at 1.4.2
Date: Mon, 11 Mar 2024 05:45:43 +0000
Message-ID: <294913.patch.41e34b0983a4@nixpkgs.nixlore.dev>
In-Reply-To: <294913@nixpkgs.nixlore.dev>
References: <294913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294913/commits/41e34b0983a40a336ae0a377603f995141ea4408
X-GitHub-Login: fsagbuya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pylablib/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/pylablib/default.nix

diff --git a/pkgs/development/python-modules/pylablib/default.nix b/pkgs/development/python-modules/pylablib/default.nix
new file mode 100644
index 000000000000..99dcf28587b6
--- /dev/null
+++ b/pkgs/development/python-modules/pylablib/default.nix
@@ -0,0 +1,50 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, numpy
+, scipy
+, pandas
+, rpyc
+, numba
+, pyft232
+, pyvisa
+, pyserial
+, pyusb
+, pyqt5
+, pyqtgraph
+}:
+
+buildPythonPackage rec {
+  pname = "pylablib";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "AlexShkarin";
+    repo = "pyLabLib";
+    rev = "v${version}";
+    hash = "sha256-4yN/mUka1VAdc5cR4Sd0UY/mmVMQ4CeRg5jnKDfzFPk=";
+  };
+
+  propagatedBuildInputs = [
+    numpy
+    scipy
+    pandas
+    rpyc
+    numba
+    pyft232
+    pyvisa
+    pyserial
+    pyusb
+    pyqt5
+    pyqtgraph
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    description = "Python package for device control and experiment automation";
+    homepage = "https://github.com/AlexShkarin/pyLabLib";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ fsagbuya ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c94340cbfd5c..8894e393f381 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10903,6 +10903,8 @@ self: super: with self; {
 
   pykwb = callPackage ../development/python-modules/pykwb { };
 
+  pylablib = callPackage ../development/python-modules/pylablib { };
+
   pylacrosse = callPackage ../development/python-modules/pylacrosse { };
 
   pylama = callPackage ../development/python-modules/pylama { };
