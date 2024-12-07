From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] hpp-plot: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:21 +0000
Message-ID: <362956.patch.f156d33390df@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/f156d33390df05c6107ffa1ad468e75b94dff315
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-plot/package.nix | 87 ++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix   |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-plot/package.nix

diff --git a/pkgs/by-name/hp/hpp-plot/package.nix b/pkgs/by-name/hp/hpp-plot/package.nix
new file mode 100644
index 000000000000..c2bd6d549e8b
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-plot/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # nativeBuildInputs
+  fetchNpmDeps,
+  nodejs,
+  npmHooks,
+  python3Packages,
+
+  # buildInputs
+  jrl-cmakemodules,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-plot";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-plot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LSneHIYHwFT0DYFY/mS8AulXAPzlWn5csH+AWM7podA=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs ++ [
+    python3Packages.python
+    npmHooks.npmConfigHook
+    nodejs
+  ];
+
+  buildInputs = [
+    jrl-cmakemodules
+  ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+    (lib.cmakeBool "USE_JS" false) # build from nix not cmake
+  ];
+
+  postPatch = ''
+    # prepare npm offline cache
+    mkdir -p node_modules
+    cd src/web_app
+    cp package.json package-lock.json ../..
+    ln -s ../../node_modules
+    cd -
+  '';
+
+  npmDeps = fetchNpmDeps {
+    name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
+    src = finalAttrs.src + "/src/web_app/";
+    hash = "sha256-GAYdugZFMygk0MXyXxf2wSsWRvn/aW4YeFH2v62IZjI=";
+  };
+  preBuild = ''
+    cd ../src/web_app
+    npm --offline run build
+    cd -
+  '';
+  postInstall = ''
+    cp -r ../src/web_app/dist $out/share/hpp-plot/webapp
+  '';
+
+  doCheck = true;
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Graphical utilities for constraint graphs in hpp-manipulation";
+    homepage = "https://github.com/humanoid-path-planner/hpp-plot";
+    changelog = "https://github.com/humanoid-path-planner/hpp-plot/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2855bf6fd379..df0af82b84f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7727,6 +7727,8 @@ self: super: with self; {
 
   hpp-gepetto-viewer = toPythonModule (pkgs.hpp-gepetto-viewer.override { python3Packages = self; });
 
+  hpp-plot = toPythonModule (pkgs.hpp-plot.override { python3Packages = self; });
+
   hpp-romeo = toPythonModule (
     pkgs.hpp-romeo.override {
       pythonSupport = true;
