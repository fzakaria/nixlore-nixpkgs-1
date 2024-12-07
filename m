From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] hpp-util: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:09 +0000
Message-ID: <362956.patch.9819930a47b3@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/9819930a47b399ace727665ffff62f43eabd328e
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-util/package.nix | 66 ++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-util/package.nix

diff --git a/pkgs/by-name/hp/hpp-util/package.nix b/pkgs/by-name/hp/hpp-util/package.nix
new file mode 100644
index 000000000000..a40cd0e1ad90
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-util/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # buildInputs
+  jrl-cmakemodules,
+
+  # propagatedBuildInputs
+  boost,
+  tinyxml-2,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-util";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-util";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+lHDypQIqNPYzfpMVTrj/A553Igo5CEOzuid7Segl0I=";
+  };
+
+  prePatch = ''
+    patchShebangs --build tests/run_debug.sh.in
+  '';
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
+    boost
+    tinyxml-2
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
+    description = "Debugging tools for the HPP project";
+    homepage = "https://github.com/humanoid-path-planner/hpp-util";
+    changelog = "https://github.com/humanoid-path-planner/hpp-util/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
