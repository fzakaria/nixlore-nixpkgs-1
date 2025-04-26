From: "Johan Larsson" <jolars@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sortedl1: init at 1.1.0
Date: Sat, 26 Apr 2025 21:59:13 +0000
Message-ID: <402148.patch.d6528d90d236@nixpkgs.nixlore.dev>
In-Reply-To: <402148@nixpkgs.nixlore.dev>
References: <402148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402148/commits/d6528d90d236ddd003ee6450214a0ad709c99df6
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sortedl1/default.nix       | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/sortedl1/default.nix

diff --git a/pkgs/development/python-modules/sortedl1/default.nix b/pkgs/development/python-modules/sortedl1/default.nix
new file mode 100644
index 000000000000..63b2fa7096df
--- /dev/null
+++ b/pkgs/development/python-modules/sortedl1/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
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
+  src = fetchFromGitHub {
+    owner = "jolars";
+    repo = "sortedl1";
+    tag = "v${version}";
+    hash = "sha256-8zDadGeHJNO0VLMIz2lDAsOUS+c1AB2wDoWDYcbLWVY=";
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
index fbd80431a5b1..d5d75a07f77e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16274,6 +16274,8 @@ self: super: with self; {
 
   sortedcontainers = callPackage ../development/python-modules/sortedcontainers { };
 
+  sortedl1 = callPackage ../development/python-modules/sortedl1 { };
+
   sotabenchapi = callPackage ../development/python-modules/sotabenchapi { };
 
   soundcard = callPackage ../development/python-modules/soundcard { };
