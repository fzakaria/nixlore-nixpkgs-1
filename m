From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/21] hpp-manipulation-urdf: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:20 +0000
Message-ID: <362956.patch.8caa1594a48c@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/8caa1594a48c04d9119efb89e1e7688a1e0c2eb4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hp/hpp-manipulation-urdf/package.nix      | 67 +++++++++++++++++++
 1 file changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-manipulation-urdf/package.nix

diff --git a/pkgs/by-name/hp/hpp-manipulation-urdf/package.nix b/pkgs/by-name/hp/hpp-manipulation-urdf/package.nix
new file mode 100644
index 000000000000..32ad8009131d
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-manipulation-urdf/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # propagatedBuildInputs
+  hpp-manipulation,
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
+  pname = "hpp-manipulation-urdf";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-manipulation-urdf";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GZT5CnOnT90gLNXnjqk7wOIiV623d3dTqxY+8T6m9SA=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+
+  buildInputs = [
+    jrl-cmakemodules
+  ];
+
+  propagatedBuildInputs = [
+    hpp-manipulation
+  ];
+
+  checkInputs = [
+    example-robot-data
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
+    description = "Implementation of a parser for hpp-manipulation";
+    homepage = "https://github.com/humanoid-path-planner/hpp-manipulation-urdf";
+    changelog = "https://github.com/humanoid-path-planner/hpp-manipulation-urdf/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
