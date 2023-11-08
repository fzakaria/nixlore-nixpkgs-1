From: "Avimitin" <dev@avimit.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wal-lang: init at rev 06498c3f5341ce687a37ad52647f300b72dff52a
Date: Wed, 08 Nov 2023 17:18:25 +0000
Message-ID: <266305.patch.5018a73f9aec@nixpkgs.nixlore.dev>
In-Reply-To: <266305@nixpkgs.nixlore.dev>
References: <266305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266305/commits/5018a73f9aec3c0a4e326f7972372cfa742e2a48
X-GitHub-Login: Avimitin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Avimitin <dev@avimit.in>
---
 .../python-modules/lark-parser/default.nix    | 18 +++++++++
 .../python-modules/pylibfst/default.nix       | 31 +++++++++++++++
 .../python-modules/wal-lang/default.nix       | 39 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  6 +++
 5 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/python-modules/lark-parser/default.nix
 create mode 100644 pkgs/development/python-modules/pylibfst/default.nix
 create mode 100644 pkgs/development/python-modules/wal-lang/default.nix

diff --git a/pkgs/development/python-modules/lark-parser/default.nix b/pkgs/development/python-modules/lark-parser/default.nix
new file mode 100644
index 000000000000..3cb48e3bda62
--- /dev/null
+++ b/pkgs/development/python-modules/lark-parser/default.nix
@@ -0,0 +1,18 @@
+{ lib, fetchPypi, buildPythonPackage }:
+ buildPythonPackage rec {
+  pname = "lark-parser";
+  version = "0.12.0";
+  format = "setuptools";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-FZZ9sfEhQBPcplsRgHRQR7m+RX1z2iJPzaPZ3U6WoTg=";
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/lark-parser/lark";
+    description = "A modern general-purpose parsing library";
+    maintainers = with maintainers; [ avimitin ];
+    license = licenses.mit;
+  };
+}
diff --git a/pkgs/development/python-modules/pylibfst/default.nix b/pkgs/development/python-modules/pylibfst/default.nix
new file mode 100644
index 000000000000..ea9cbea85d2b
--- /dev/null
+++ b/pkgs/development/python-modules/pylibfst/default.nix
@@ -0,0 +1,31 @@
+{ lib, buildPythonPackage, setuptools, cmake, zlib, fetchPypi, cffi }:
+buildPythonPackage rec {
+  pname = "pylibfst";
+  version = "0.2.0";
+  format = "pyproject";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-/aAEfGuuJgEKQuXgdH67P3mo7wjFBWNRksl0Up0ylSU=";
+  };
+  dontUseCmakeConfigure = true;
+  nativeBuildInputs = [
+    cmake
+    setuptools
+  ];
+
+  buildInputs = [
+    zlib
+  ];
+
+  propagatedBuildInputs = [
+    cffi
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/mschlaegl/pylibfst";
+    description = "Handle Fast Signal Traces (fst) in Python";
+    maintainers = with maintainers; [ avimitin ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/development/python-modules/wal-lang/default.nix b/pkgs/development/python-modules/wal-lang/default.nix
new file mode 100644
index 000000000000..f3dd705a8004
--- /dev/null
+++ b/pkgs/development/python-modules/wal-lang/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, pip
+, importlib-resources
+, lark-parser
+, pylibfst
+}:
+buildPythonPackage {
+  pname = "wal-lang";
+  version = "unstable-2023-08-12";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "ics-jku";
+    repo = "wal";
+    rev = "06498c3f5341ce687a37ad52647f300b72dff52a";
+    hash = "sha256-gdgaqpbWtc66FEwhTV0AI88TLyfUheBQo4AuZgNyTKY=";
+  };
+
+  nativeBuildInputs = [
+    pip
+  ];
+
+  propagatedBuildInputs = [
+    importlib-resources
+    lark-parser
+    pylibfst
+  ];
+
+  doCheck = false;
+
+  meta = with lib; {
+    homepage = "https://github.com/ics-jku/wal";
+    description = "Programmable waveform analysis";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ avimitin ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af609d1e8a3a..c9741d41940a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41368,6 +41368,8 @@ with pkgs;
 
   wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
 
+  wal-lang = with python3Packages; toPythonApplication wal-lang;
+
   wamr = callPackage ../development/interpreters/wamr { };
 
   wasmer = callPackage ../development/interpreters/wasmer {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 806d4d6609fa..ada78180a436 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6018,6 +6018,8 @@ self: super: with self; {
 
   lark = callPackage ../development/python-modules/lark { };
 
+  lark-parser = callPackage ../development/python-modules/lark-parser { };
+
   laspy = callPackage ../development/python-modules/laspy { };
 
   laszip = callPackage ../development/python-modules/laszip {
@@ -10322,6 +10324,8 @@ self: super: with self; {
 
   pylibdmtx = callPackage ../development/python-modules/pylibdmtx { };
 
+  pylibfst = callPackage ../development/python-modules/pylibfst { };
+
   pylibftdi = callPackage ../development/python-modules/pylibftdi {
     inherit (pkgs) libusb1;
   };
@@ -15502,6 +15506,8 @@ self: super: with self; {
 
   walrus = callPackage ../development/python-modules/walrus { };
 
+  wal-lang = callPackage ../development/python-modules/wal-lang { };
+
   wand = callPackage ../development/python-modules/wand { };
 
   wandb = callPackage ../development/python-modules/wandb { };
