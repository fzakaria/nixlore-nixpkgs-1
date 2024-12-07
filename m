From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] hpp-bezier-com-traj: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:12 +0000
Message-ID: <362956.patch.d7fb4f080f6f@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/d7fb4f080f6fd06ea8971985b962d57948e78a36
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hp/hpp-bezier-com-traj/package.nix        | 101 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   7 ++
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-bezier-com-traj/package.nix

diff --git a/pkgs/by-name/hp/hpp-bezier-com-traj/package.nix b/pkgs/by-name/hp/hpp-bezier-com-traj/package.nix
new file mode 100644
index 000000000000..51cd7c3ad94e
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-bezier-com-traj/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  pythonSupport ? false,
+  python3Packages,
+
+  # buildInputs
+  jrl-cmakemodules,
+
+  # propagatedBuildInputs
+  cddlib,
+  clp,
+  glpk,
+  hpp-centroidal-dynamics,
+  ndcurves,
+  qpoases,
+
+  # nativeCheckInputs
+  ctestCheckHook,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-bezier-com-traj";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-bezier-com-traj";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-G/ZhCUmrMqKXiNJ9fti9wdRLbFK1cCvr5/S3w7WgTsA=";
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
+    jrl-cmakemodules
+  ];
+
+  propagatedBuildInputs = [
+    cddlib
+    clp
+    glpk
+    qpoases
+  ]
+  ++ lib.optionals pythonSupport [
+    python3Packages.hpp-centroidal-dynamics
+    python3Packages.ndcurves
+  ]
+  ++ lib.optionals (!pythonSupport) [
+    hpp-centroidal-dynamics
+    ndcurves
+  ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+  ]
+  ++ lib.optionals pythonSupport [
+    python3Packages.pythonImportsCheckHook
+  ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+    (lib.cmakeBool "USE_GLPK" true)
+  ];
+
+  disabledTests = lib.optionals stdenv.targetPlatform.isDarwin [
+    "transition"
+  ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "hpp_bezier_com_traj" ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Multi contact trajectory generation for the COM using Bezier curves";
+    homepage = "https://github.com/humanoid-path-planner/hpp-bezier-com-traj";
+    changelog = "https://github.com/humanoid-path-planner/hpp-bezier-com-traj/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 417b4dc74a31..6ca8aa736f04 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7697,6 +7697,13 @@ self: super: with self; {
 
   hpccm = callPackage ../development/python-modules/hpccm { };
 
+  hpp-bezier-com-traj = toPythonModule (
+    pkgs.hpp-bezier-com-traj.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
+
   hpp-centroidal-dynamics = toPythonModule (
     pkgs.hpp-centroidal-dynamics.override {
       pythonSupport = true;
