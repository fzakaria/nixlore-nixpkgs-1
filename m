From: "Thomas Nixon" <tom@tomn.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.opencamlib: init at 2023.01.11
Date: Wed, 19 Mar 2025 18:12:51 +0000
Message-ID: <391343.patch.b3c14f245671@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/b3c14f245671ed1b6e1aac1cf6db21135e0ab48b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/opencamlib/default.nix     | 67 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/opencamlib/default.nix

diff --git a/pkgs/development/python-modules/opencamlib/default.nix b/pkgs/development/python-modules/opencamlib/default.nix
new file mode 100644
index 000000000000..82b817adae30
--- /dev/null
+++ b/pkgs/development/python-modules/opencamlib/default.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  scikit-build-core,
+  cmake,
+  ninja,
+  stdenv,
+  llvmPackages,
+  boost,
+  python,
+}:
+
+buildPythonPackage rec {
+  pname = "opencamlib";
+  version = "2023.01.11";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aewallin";
+    repo = "opencamlib";
+    tag = version;
+    hash = "sha256-pUj71PdWo902dqF9O6SLnpvFooFU2OfLBv8hAVsH/iA=";
+  };
+
+  build-system = [
+    scikit-build-core
+  ];
+
+  buildInputs = [
+    boost
+  ] ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+  ];
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail 'version = "2022.12.18"' 'version = "${version}"'
+  '';
+
+  dontUseCmakeConfigure = true;
+  env.CMAKE_ARGS = "-DVERSION_STRING=${version} -DBoost_USE_STATIC_LIBS=OFF";
+
+  pythonImportsCheck = [ "opencamlib" ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    pushd examples/python
+    # this produces a lot of non-actionalble lines on stdout
+    ${python.interpreter} test.py > /dev/null
+    popd
+
+    runHook postCheck
+  '';
+
+  meta = {
+    homepage = "https://github.com/aewallin/opencamlib";
+    description = "Open source computer aided manufacturing algorithms library";
+    # from src/deb/debian_copyright.txt
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ tomjnixon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ebcbb4eefda6..7d5afb755c8d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10243,6 +10243,8 @@ self: super: with self; {
     openbabel = callPackage ../development/libraries/openbabel { inherit (self) python; };
   };
 
+  opencamlib = callPackage ../development/python-modules/opencamlib { };
+
   opencensus = callPackage ../development/python-modules/opencensus { };
 
   opencensus-context = callPackage ../development/python-modules/opencensus-context { };
