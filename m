From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/21] hpp-doc: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:24 +0000
Message-ID: <362956.patch.3e5b26e4ee60@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/3e5b26e4ee608eff87bd5ce7040ff8b8181c708f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-doc/package.nix | 67 +++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix  |  2 +
 2 files changed, 69 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-doc/package.nix

diff --git a/pkgs/by-name/hp/hpp-doc/package.nix b/pkgs/by-name/hp/hpp-doc/package.nix
new file mode 100644
index 000000000000..83f9032352ed
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-doc/package.nix
@@ -0,0 +1,67 @@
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
+  pname = "hpp-doc";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-doc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-wP+f4n98cXuCUDfLdj3r9EfNKsWdkhklyCAiQyHJ0vg=";
+  };
+
+  prePatch = ''
+    patchShebangs --build scripts/packageDep
+  '';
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
+    python3Packages.hpp-practicals
+    python3Packages.hpp-tutorial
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
+    description = "Documentation for project Humanoid Path Planner";
+    homepage = "https://github.com/humanoid-path-planner/hpp-doc";
+    changelog = "https://github.com/humanoid-path-planner/hpp-doc/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4bd52e892b20..d5d0c6d88a9b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7718,6 +7718,8 @@ self: super: with self; {
     }
   );
 
+  hpp-doc = toPythonModule (pkgs.hpp-doc.override { python3Packages = self; });
+
   hpp-environments = toPythonModule (
     pkgs.hpp-environments.override {
       pythonSupport = true;
