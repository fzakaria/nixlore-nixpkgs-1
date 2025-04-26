From: "Johan Larsson" <jolars@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.download: init at 0.3.5
Date: Sat, 26 Apr 2025 21:33:45 +0000
Message-ID: <402140.patch.097457111f7c@nixpkgs.nixlore.dev>
In-Reply-To: <402140@nixpkgs.nixlore.dev>
References: <402140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402140/commits/097457111f7c11cd49e80d4d072fdc849e249947
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/download/default.nix       | 43 +++++++++++++++
 .../python-modules/sortedl1/default.nix       | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 99 insertions(+)
 create mode 100644 pkgs/development/python-modules/download/default.nix
 create mode 100644 pkgs/development/python-modules/sortedl1/default.nix

diff --git a/pkgs/development/python-modules/download/default.nix b/pkgs/development/python-modules/download/default.nix
new file mode 100644
index 000000000000..7ba6e55f2d52
--- /dev/null
+++ b/pkgs/development/python-modules/download/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  requests,
+  six,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "download";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-iEqIVHWzzb7Aqid+QWQ5lcM5Sh4GSggW9T//rko4ITA=";
+  };
+
+  build-system = [
+    setuptools
+    wheel
+  ];
+
+  dependencies = [
+    requests
+    six
+    tqdm
+  ];
+
+  pythonImportsCheck = [
+    "download"
+  ];
+
+  meta = {
+    description = "Quick module to help downloading files using python";
+    homepage = "https://github.com/choldgraf/download";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ jolars ];
+  };
+}
diff --git a/pkgs/development/python-modules/sortedl1/default.nix b/pkgs/development/python-modules/sortedl1/default.nix
new file mode 100644
index 000000000000..49ec1250b7c1
--- /dev/null
+++ b/pkgs/development/python-modules/sortedl1/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pytestCheckHook,
+  pybind11,
+  scikit-build-core,
+  numpy,
+  scikit-learn,
+  scipy,
+  cmake,
+  ninja,
+}:
+
+buildPythonPackage rec {
+  pname = "sortedl1";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-bon1d6r18eayuqhhK8zAckFWGSilX3eUc213HSeO2dQ=";
+  };
+
+  build-system = [
+    pybind11
+    scikit-build-core
+    cmake
+    ninja
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  dependencies = [
+    numpy
+    scikit-learn
+    scipy
+  ];
+
+  pythonImportsCheck = [
+    "sortedl1"
+  ];
+
+  nativeBuildInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Sorted L-One Penalized Estimation";
+    homepage = "https://jolars.github.io/sortedl1/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ jolars ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fbd80431a5b1..d239387b3a68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4165,6 +4165,8 @@ self: super: with self; {
 
   doubleratchet = callPackage ../development/python-modules/doubleratchet { };
 
+  download = callPackage ../development/python-modules/download { };
+
   downloader-cli = callPackage ../development/python-modules/downloader-cli { };
 
   doxmlparser = callPackage ../development/tools/documentation/doxygen/doxmlparser.nix { };
