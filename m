From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/21] hpp-universal-robot: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:16 +0000
Message-ID: <362956.patch.f1633a07bd32@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/f1633a07bd323ee5b66e7fdcfb2c7ef4cb3f0e87
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hp/hpp-universal-robot/package.nix        | 65 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  7 ++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-universal-robot/package.nix

diff --git a/pkgs/by-name/hp/hpp-universal-robot/package.nix b/pkgs/by-name/hp/hpp-universal-robot/package.nix
new file mode 100644
index 000000000000..881218affdea
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-universal-robot/package.nix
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
+  pname = "hpp-universal-robot";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-universal-robot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-yswXIuuX1Mcc8DcaNiuCmA24r5LPd4+O+dZ/0YZn5Y8=";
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
+    description = "Data specific to robots ur5 and ur10";
+    homepage = "https://github.com/humanoid-path-planner/hpp-universal-robot";
+    changelog = "https://github.com/humanoid-path-planner/hpp-universal-robot/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b29de8377c18..2b4170fc1c01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7725,6 +7725,13 @@ self: super: with self; {
     }
   );
 
+  hpp-universal-robot = toPythonModule (
+    pkgs.hpp-universal-robot.override {
+      pythonSupport = true;
+      python3Packages = self;
+    }
+  );
+
   hs-dbus-signature = callPackage ../development/python-modules/hs-dbus-signature { };
 
   hsaudiotag3k = callPackage ../development/python-modules/hsaudiotag3k { };
