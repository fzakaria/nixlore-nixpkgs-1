From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] hpp-practicals: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:23 +0000
Message-ID: <362956.patch.5d227211a368@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/5d227211a368f843c38226144a327529e90a77f4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-practicals/package.nix | 63 ++++++++++++++++++++++
 pkgs/top-level/python-packages.nix         |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-practicals/package.nix

diff --git a/pkgs/by-name/hp/hpp-practicals/package.nix b/pkgs/by-name/hp/hpp-practicals/package.nix
new file mode 100644
index 000000000000..5e9ab5525f39
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-practicals/package.nix
@@ -0,0 +1,63 @@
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
+  pname = "hpp-practicals";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-practicals";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-KXPqdBxcY0bt0eZq2EfNmpvjBRAtGKQCuGD+4uZOleQ=";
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
+    python3Packages.hpp-plot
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
+    description = "Practicals for Humanoid Path Planner software";
+    homepage = "https://github.com/humanoid-path-planner/hpp-practicals";
+    changelog = "https://github.com/humanoid-path-planner/hpp-practicals/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3969b78a56a9..4bd52e892b20 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7729,6 +7729,8 @@ self: super: with self; {
 
   hpp-plot = toPythonModule (pkgs.hpp-plot.override { python3Packages = self; });
 
+  hpp-practicals = toPythonModule (pkgs.hpp-practicals.override { python3Packages = self; });
+
   hpp-romeo = toPythonModule (
     pkgs.hpp-romeo.override {
       pythonSupport = true;
