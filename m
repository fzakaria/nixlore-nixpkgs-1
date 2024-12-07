From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/21] hpp-tutorial: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:22 +0000
Message-ID: <362956.patch.e0f66fc6c2ab@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/e0f66fc6c2ab2613e39bfb7365df043ed2c502bd
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-tutorial/package.nix | 62 ++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix       |  2 +
 2 files changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-tutorial/package.nix

diff --git a/pkgs/by-name/hp/hpp-tutorial/package.nix b/pkgs/by-name/hp/hpp-tutorial/package.nix
new file mode 100644
index 000000000000..3181da00717b
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-tutorial/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # nativeBuildInputs
+  python3Packages,
+
+  # buildInputs
+  jrl-cmakemodules,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-tutorial";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-tutorial";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LD+2e1vLY74i5u5sn0XUA0iyGTuRRLaYSa5q1m+Hc6Q=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs ++ [
+    python3Packages.python
+  ];
+
+  buildInputs = [
+    jrl-cmakemodules
+  ];
+
+  propagatedBuildInputs = [
+    python3Packages.hpp-gepetto-viewer
+  ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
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
+    description = "Tutorial for humanoid path planner platform";
+    homepage = "https://github.com/humanoid-path-planner/hpp-tutorial";
+    changelog = "https://github.com/humanoid-path-planner/hpp-tutorial/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df0af82b84f7..3969b78a56a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7736,6 +7736,8 @@ self: super: with self; {
     }
   );
 
+  hpp-tutorial = toPythonModule (pkgs.hpp-tutorial.override { python3Packages = self; });
+
   hpp-universal-robot = toPythonModule (
     pkgs.hpp-universal-robot.override {
       pythonSupport = true;
