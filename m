From: "Dennis Wuitz" <dennish@wuitz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/22] python3Packages.parselmouth: init at 0.4.4
Date: Wed, 31 Jul 2024 00:43:50 +0000
Message-ID: <331179.patch.b19b62fc6500@nixpkgs.nixlore.dev>
In-Reply-To: <331179@nixpkgs.nixlore.dev>
References: <331179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331179/commits/b19b62fc6500323a82a46719f8bba464b9cbf7a0
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/parselmouth/default.nix    | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/parselmouth/default.nix

diff --git a/pkgs/development/python-modules/parselmouth/default.nix b/pkgs/development/python-modules/parselmouth/default.nix
new file mode 100644
index 000000000000..e23a91f3fbd6
--- /dev/null
+++ b/pkgs/development/python-modules/parselmouth/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  cmake,
+  fetchFromGitHub,
+  numpy,
+  pytest-lazy-fixtures,
+  pytestCheckHook,
+  pythonOlder,
+  scikit-build,
+  setuptools,
+  wheel,
+}:
+
+buildPythonPackage rec {
+  pname = "parselmouth";
+  version = "0.4.4";
+  pyproject = true;
+  build-system = [
+    cmake
+    scikit-build
+    setuptools
+    wheel
+  ];
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "YannickJadoul";
+    repo = "Parselmouth";
+    # rev = "refs/tags/v${version}";
+    rev = "5bbb97a6a33778746b67cd07c084fe5ae91ac437";
+    # hash = "sha256-aRA61CNAXCbcZfljUEHne95TL6T8nDUUOM6DTHRpizo=";
+    hash = "sha256-BYOTqSWVE/luZCpeUu/i9TDvPH7RvecxJFzEk6jyCSk=";
+  };
+
+  fmt = fetchFromGitHub {
+    owner = "fmtlib";
+    repo = "fmt";
+    rev = "7bdf0628b1276379886c7f6dda2cef2b3b374f0b";
+    sha256 = "sha256-SbzWk4u1Dt/944N+hiAu/zd49dUXTR2BXs2Ki8fZHiI=";
+  };
+
+  postPatch = ''
+    cp -r --no-preserve=all ${fmt.outPath}/* ./extern/fmt
+
+    # Remove X11 dependency
+    # https://github.com/YannickJadoul/Parselmouth/issues/98
+    # substituteInPlace praat/sys/CMakeLists.txt --replace " sendpraat.c" ""
+
+    # Fix 'uint32_t' does not name a type error
+    # substituteInPlace pybind11/include/pybind11/attr.h --replace "/// Annotation for methods" "#include <stdint.h>"
+  '';
+
+  configurePhase = ''
+    export MAKEFLAGS=-j$NIX_BUILD_CORES
+  '';
+
+  dontUseCmakeConfigure = true;
+
+  propagatedBuildInputs = [ numpy ];
+
+  nativeCheckInputs = [ pytest-lazy-fixtures pytestCheckHook ];
+
+  pythonImportsCheck = [ "parselmouth" ];
+
+  meta = {
+    description = "Praat in Python, the Pythonic way";
+    homepage = "https://github.com/YannickJadoul/Parselmouth";
+    changelog = "https://github.com/YannickJadoul/Parselmouth/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ derdennisop ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e4c373f8616..ac8f9f2884fd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9738,6 +9738,8 @@ self: super: with self; {
 
   parsel = callPackage ../development/python-modules/parsel { };
 
+  parselmouth = callPackage ../development/python-modules/parselmouth { };
+
   parse-type = callPackage ../development/python-modules/parse-type { };
 
   parsimonious = callPackage ../development/python-modules/parsimonious { };
