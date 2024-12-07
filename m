From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] hpp-baxter: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:14 +0000
Message-ID: <362956.patch.16f577ed5605@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/16f577ed560554a2fe375af9d5db983578049544
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-baxter/package.nix | 65 ++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix     |  7 +++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-baxter/package.nix

diff --git a/pkgs/by-name/hp/hpp-baxter/package.nix b/pkgs/by-name/hp/hpp-baxter/package.nix
new file mode 100644
index 000000000000..22236c6b9c94
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-baxter/package.nix
@@ -0,0 +1,65 @@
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
+  example-robot-data,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-baxter";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-baxter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-fFUQ2IVf9V5PH9b5xeXhU7r52N9FYRefjNUwyXaGGIk=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs =
+    jrl-cmakemodules.docsNativeBuildInputs ++ lib.optional pythonSupport python3Packages.python;
+
+  buildInputs = [
+    jrl-cmakemodules
+  ];
+
+  propagatedBuildInputs = [
+    example-robot-data
+  ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+    (lib.cmakeBool "BUILD_PYTHON_INTERFACE" pythonSupport)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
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
+    description = "Wrappers for Baxter robot in HPP";
+    homepage = "https://github.com/humanoid-path-planner/hpp-baxter";
+    changelog = "https://github.com/humanoid-path-planner/hpp-baxter/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6ca8aa736f04..b29de8377c18 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7697,6 +7697,13 @@ self: super: with self; {
 
   hpccm = callPackage ../development/python-modules/hpccm { };
 
+  hpp-baxter = toPythonModule (
+    pkgs.hpp-baxter.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
+
   hpp-bezier-com-traj = toPythonModule (
     pkgs.hpp-bezier-com-traj.override {
       pythonSupport = true;
