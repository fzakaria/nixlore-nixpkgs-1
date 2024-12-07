From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] hpp-gepetto-viewer: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:18 +0000
Message-ID: <362956.patch.b80636ce097b@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/b80636ce097bfd4bead235b99b6cd8134725902c
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/hp/hpp-gepetto-viewer/package.nix | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-gepetto-viewer/package.nix

diff --git a/pkgs/by-name/hp/hpp-gepetto-viewer/package.nix b/pkgs/by-name/hp/hpp-gepetto-viewer/package.nix
new file mode 100644
index 000000000000..d03bc9fb995f
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-gepetto-viewer/package.nix
@@ -0,0 +1,66 @@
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
+  pname = "hpp-gepetto-viewer";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-gepetto-viewer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Ml7ehrhUYtC7yvAF4+a0+dgpSXIZW86SnshovJ1XvRU=";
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
+    python3Packages.boost
+    python3Packages.hpp-python
+    python3Packages.pycollada
+    python3Packages.trimesh
+    python3Packages.viser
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
+    description = "Display of hpp robots and obstacles in gepetto-viewer";
+    homepage = "https://github.com/humanoid-path-planner/hpp-gepetto-viewer";
+    changelog = "https://github.com/humanoid-path-planner/hpp-gepetto-viewer/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 91a8c2d1138c..2855bf6fd379 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7725,6 +7725,8 @@ self: super: with self; {
     }
   );
 
+  hpp-gepetto-viewer = toPythonModule (pkgs.hpp-gepetto-viewer.override { python3Packages = self; });
+
   hpp-romeo = toPythonModule (
     pkgs.hpp-romeo.override {
       pythonSupport = true;
