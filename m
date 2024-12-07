From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/21] hpp-core: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:15 +0000
Message-ID: <362956.patch.be09c7fea593@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/be09c7fea593a567061515018204edd272a45070
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-core/package.nix | 62 ++++++++++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-core/package.nix

diff --git a/pkgs/by-name/hp/hpp-core/package.nix b/pkgs/by-name/hp/hpp-core/package.nix
new file mode 100644
index 000000000000..368db917f81f
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-core/package.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # buildInputs
+  jrl-cmakemodules,
+
+  # propagatedBuildInputs
+  hpp-constraints,
+  proxsuite,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-core";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-core";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iNEpNfjvAPiQv4cS1MDZ/WMsGL55H863EbcMnoUZgD4=";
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
+    hpp-constraints
+    proxsuite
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
+    description = "The core algorithms of the Humanoid Path Planner framework";
+    homepage = "https://github.com/humanoid-path-planner/hpp-core";
+    changelog = "https://github.com/humanoid-path-planner/hpp-core/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
