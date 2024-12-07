From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/21] hpp-python: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:26 +0000
Message-ID: <362956.patch.e174f82b36d6@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/e174f82b36d633d7c4aeec7221993fe88638ae56
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-python/package.nix | 98 ++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix     |  2 +
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-python/package.nix

diff --git a/pkgs/by-name/hp/hpp-python/package.nix b/pkgs/by-name/hp/hpp-python/package.nix
new file mode 100644
index 000000000000..c5503ba4ae26
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-python/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # nativeBuildInputs
+  python3Packages,
+
+  # propagatedBuildInputs
+  jrl-cmakemodules,
+  hpp-util,
+  hpp-pinocchio,
+  hpp-constraints,
+  hpp-core,
+  hpp-manipulation,
+  hpp-manipulation-urdf,
+
+  # checkInputs
+  example-robot-data,
+  hpp-environments,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-python";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2vbwujdCcDem1q1Iw45euTMeHZnnlvrnAufkSRMzwko=";
+  };
+
+  prePatch = ''
+    patchShebangs doc/configure.py
+  '';
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs ++ [
+    python3Packages.pybind11-stubgen
+  ];
+
+  buildInputs = [
+    jrl-cmakemodules
+    python3Packages.boost
+  ];
+
+  propagatedBuildInputs = [
+    hpp-util
+    hpp-pinocchio
+    hpp-constraints
+    hpp-core
+    hpp-manipulation
+    hpp-manipulation-urdf
+    python3Packages.eigenpy
+    python3Packages.lxml
+    python3Packages.pinocchio
+  ];
+
+  checkInputs = [
+    example-robot-data
+    hpp-environments
+  ];
+
+  nativeCheckInputs = [
+    python3Packages.pythonImportsCheckHook
+  ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+  ];
+
+  pythonImportsCheck = [
+    "pyhpp"
+  ];
+
+  doCheck = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "python bindings for HPP, based on boost python";
+    homepage = "https://github.com/humanoid-path-planner/hpp-python/";
+    changelog = "https://github.com/humanoid-path-planner/hpp-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.linux; # TODO: macos
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5d0c6d88a9b..c30a3a84dae2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7733,6 +7733,8 @@ self: super: with self; {
 
   hpp-practicals = toPythonModule (pkgs.hpp-practicals.override { python3Packages = self; });
 
+  hpp-python = toPythonModule (pkgs.hpp-python.override { python3Packages = self; });
+
   hpp-romeo = toPythonModule (
     pkgs.hpp-romeo.override {
       pythonSupport = true;
