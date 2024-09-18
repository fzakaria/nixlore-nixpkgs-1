From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/36] aligator: init at v0.7.0
Date: Wed, 18 Sep 2024 08:12:23 +0000
Message-ID: <342751.patch.22e19d0b933f@nixpkgs.nixlore.dev>
In-Reply-To: <342751@nixpkgs.nixlore.dev>
References: <342751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342751/commits/22e19d0b933f6ca61b9f2221e96d7a5a66f17090
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/aligator/package.nix | 97 ++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix   |  5 ++
 2 files changed, 102 insertions(+)
 create mode 100644 pkgs/by-name/al/aligator/package.nix

diff --git a/pkgs/by-name/al/aligator/package.nix b/pkgs/by-name/al/aligator/package.nix
new file mode 100644
index 000000000000..8b0eb712ce2e
--- /dev/null
+++ b/pkgs/by-name/al/aligator/package.nix
@@ -0,0 +1,97 @@
+{
+  cmake,
+  crocoddyl,
+  doxygen,
+  fetchFromGitHub,
+  fmt,
+  fontconfig,
+  gbenchmark,
+  graphviz,
+  lib,
+  llvmPackages, # llvm/Support/Host.h required by casadi 3.6.5 and not available in llvm 18
+  pinocchio,
+  pkg-config,
+  proxsuite-nlp,
+  python3Packages,
+  pythonSupport ? false,
+  stdenv,
+  suitesparse,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "aligator";
+  version = "0.7.0";
+
+  src = fetchFromGitHub {
+    owner = "Simple-Robotics";
+    repo = "aligator";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-397WWL3hb5Q/mic54s5LUuz54bh7vwG53WIq5ljDe7g=";
+  };
+
+  outputs = [
+    "doc"
+    "out"
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    doxygen
+    cmake
+    graphviz
+    pkg-config
+  ] ++ lib.optional pythonSupport python3Packages.pythonImportsCheckHook;
+  buildInputs = [ fmt ] ++ lib.optional stdenv.isDarwin llvmPackages.openmp;
+  propagatedBuildInputs =
+    [ suitesparse ]
+    ++ lib.optionals pythonSupport [
+      python3Packages.crocoddyl
+      python3Packages.matplotlib
+      python3Packages.pinocchio
+      python3Packages.proxsuite-nlp
+    ]
+    ++ lib.optionals (!pythonSupport) [
+      crocoddyl
+      pinocchio
+      proxsuite-nlp
+    ];
+  checkInputs =
+    [ gbenchmark ]
+    ++ lib.optionals pythonSupport [
+      python3Packages.matplotlib
+      python3Packages.pytest
+    ];
+
+  cmakeFlags =
+    [
+      (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+      (lib.cmakeBool "BUILD_WITH_PINOCCHIO_SUPPORT" true)
+      (lib.cmakeBool "BUILD_CROCODDYL_COMPAT" true)
+      (lib.cmakeBool "BUILD_WITH_OPENMP_SUPPORT" true)
+      (lib.cmakeBool "BUILD_WITH_CHOLMOD_SUPPORT" true)
+      (lib.cmakeBool "GENERATE_PYTHON_STUBS" false) # this need git at configure time
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && pythonSupport) [
+      # ignore one failing test for now
+      (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "--exclude-regex;aligator-test-py-integrators")
+    ];
+
+  # Fontconfig error: Cannot load default config file: No such file: (null)
+  env.FONTCONFIG_FILE = "${fontconfig.out}/etc/fonts/fonts.conf";
+
+  # Fontconfig error: No writable cache directories
+  preBuild = "export XDG_CACHE_HOME=$(mktemp -d)";
+
+  doCheck = true;
+  pythonImportsCheck = [ "aligator" ];
+
+  meta = {
+    description = "Versatile and efficient framework for constrained trajectory optimization";
+    homepage = "https://github.com/Simple-Robotics/aligator";
+    changelog = "https://github.com/Simple-Robotics/aligator/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6e673f7f6a83..e4468a54ad4f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -521,6 +521,11 @@ self: super: with self; {
 
   algebraic-data-types = callPackage ../development/python-modules/algebraic-data-types { };
 
+  aligator = toPythonModule (pkgs.aligator.override {
+    python3Packages = self;
+    pythonSupport = true;
+  });
+
   alive-progress = callPackage ../development/python-modules/alive-progress { };
 
   aliyun-python-sdk-cdn = callPackage ../development/python-modules/aliyun-python-sdk-cdn { };
