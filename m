From: "Sergey Kazenyuk" <kazenyuk@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ale-py: fix for darwin, propagate cmakeFlags
Date: Fri, 31 Jan 2025 18:45:45 +0000
Message-ID: <378335.patch.e9cefca6c05b@nixpkgs.nixlore.dev>
In-Reply-To: <378335@nixpkgs.nixlore.dev>
References: <378335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378335/commits/e9cefca6c05b7be022a1049ccec939aa281e7eba
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ale-py/default.nix         | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
index 8eebc721928e..1d6f33393743 100644
--- a/pkgs/development/python-modules/ale-py/default.nix
+++ b/pkgs/development/python-modules/ale-py/default.nix
@@ -59,6 +59,15 @@ buildPythonPackage rec {
     typing-extensions
   ] ++ lib.optionals (pythonOlder "3.10") [ importlib-metadata ];
 
+  # To propagate `cmakeFlags` inject `CMAKE_ARGS` into setuptools' invocation
+  # of cmake. Shell variables' expansions won't be performed, use `preConfigure`
+  # to prepare flags that rely on it
+  patchPhase = ''
+    substituteInPlace setup.py \
+      --replace-fail "cmake_args = [" \
+      "cmake_args = os.environ.get(\"CMAKE_ARGS\", \"\").split() + ["
+  '';
+
   postPatch =
     # Relax the pybind11 version
     ''
@@ -68,6 +77,15 @@ buildPythonPackage rec {
 
   dontUseCmakeConfigure = true;
 
+  preConfigure = ''
+    export CMAKE_ARGS=$cmakeFlags "''${cmakeFlagsArray[@]}"
+  '';
+
+  cmakeFlags = lib.optional stdenv.isDarwin [
+    "-DCMAKE_CXX_COMPILER_AR=${stdenv.cc}/bin/ar"
+    "-DCMAKE_CXX_COMPILER_RANLIB=${stdenv.cc}/bin/ranlib"
+  ];
+
   pythonImportsCheck = [ "ale_py" ];
 
   nativeCheckInputs = [
@@ -87,6 +105,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/Farama-Foundation/Arcade-Learning-Environment/releases/tag/v${version}";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [ billhuang ];
-    broken = stdenv.hostPlatform.isDarwin; # fails to link with missing library
   };
 }
