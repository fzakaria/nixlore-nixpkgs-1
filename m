From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/21] hpp-romeo: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:17 +0000
Message-ID: <362956.patch.20e860d550df@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/20e860d550dfe2afde311203bb50d722b2f67608
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-romeo/package.nix | 65 +++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix    |  7 +++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-romeo/package.nix

diff --git a/pkgs/by-name/hp/hpp-romeo/package.nix b/pkgs/by-name/hp/hpp-romeo/package.nix
new file mode 100644
index 000000000000..cfe07a2c0984
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-romeo/package.nix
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
+  # checkInputs
+  example-robot-data,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-romeo";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-romeo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ku75cAlEEOdsAFWv/Xrl0zmQvDYuzPOAfVeO2oHaIc0=";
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
+  checkInputs = [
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
+    description = "Python and ros launch files for Romeo robot in hpp";
+    homepage = "https://github.com/humanoid-path-planner/hpp_romeo";
+    changelog = "https://github.com/humanoid-path-planner/hpp_romeo/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2b4170fc1c01..91a8c2d1138c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7725,6 +7725,13 @@ self: super: with self; {
     }
   );
 
+  hpp-romeo = toPythonModule (
+    pkgs.hpp-romeo.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
+
   hpp-universal-robot = toPythonModule (
     pkgs.hpp-universal-robot.override {
       pythonSupport = true;
