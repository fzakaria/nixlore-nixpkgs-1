From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] hpp-centroidal-dynamics: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:07 +0000
Message-ID: <362956.patch.91cebd99c9a7@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/91cebd99c9a75933465d06a36c4f25767c48d804
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hp/hpp-centroidal-dynamics/package.nix    | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  7 ++
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-centroidal-dynamics/package.nix

diff --git a/pkgs/by-name/hp/hpp-centroidal-dynamics/package.nix b/pkgs/by-name/hp/hpp-centroidal-dynamics/package.nix
new file mode 100644
index 000000000000..57fdcebb2656
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-centroidal-dynamics/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  pythonSupport ? false,
+  python3Packages,
+
+  # buildInputs
+  cddlib,
+  clp,
+  jrl-cmakemodules,
+  qpoases,
+
+  # propagatedBuildInputs
+  boost,
+  eigen,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-centroidal-dynamics";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-centroidal-dynamics";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-evmvgfZpW6OHFzhQPfRZ8rmGLBsfgJ0j4oOsnfZDge0=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs =
+    jrl-cmakemodules.docsNativeBuildInputs
+    ++ lib.optionals pythonSupport [
+      python3Packages.python
+    ];
+
+  buildInputs = [
+    cddlib
+    clp
+    jrl-cmakemodules
+    qpoases
+  ];
+
+  propagatedBuildInputs = [
+    eigen
+  ]
+  ++ lib.optionals pythonSupport [
+    python3Packages.boost
+    python3Packages.eigenpy
+  ]
+  ++ lib.optional (!pythonSupport) boost;
+
+  nativeCheckInputs = lib.optionals pythonSupport [
+    python3Packages.pythonImportsCheckHook
+  ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+    (lib.cmakeBool "BUILD_WITH_CLP" true)
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "hpp_centroidal_dynamics" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Utility classes to check the (robust) equilibrium of a system in contact with the environment.";
+    homepage = "https://github.com/humanoid-path-planner/hpp-centroidal-dynamics";
+    changelog = "https://github.com/humanoid-path-planner/hpp-centroidal-dynamics/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e092979777f3..4e468790c239 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7697,6 +7697,13 @@ self: super: with self; {
 
   hpccm = callPackage ../development/python-modules/hpccm { };
 
+  hpp-centroidal-dynamics = toPythonModule (
+    pkgs.hpp-centroidal-dynamics.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
+
   hs-dbus-signature = callPackage ../development/python-modules/hs-dbus-signature { };
 
   hsaudiotag3k = callPackage ../development/python-modules/hsaudiotag3k { };
