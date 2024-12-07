From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/21] hpp-manipulation: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:19 +0000
Message-ID: <362956.patch.c827819cf8e4@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/c827819cf8e45955150489ee2104ceb56e40e031
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-manipulation/package.nix | 62 ++++++++++++++++++++
 1 file changed, 62 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-manipulation/package.nix

diff --git a/pkgs/by-name/hp/hpp-manipulation/package.nix b/pkgs/by-name/hp/hpp-manipulation/package.nix
new file mode 100644
index 000000000000..878a3ad7c50e
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-manipulation/package.nix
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
+  hpp-core,
+  hpp-universal-robot,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-manipulation";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-manipulation";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aljpqMqEJ7ZnwkbuDGkortYxeRZ3vcPquJp7MR6kXc0=";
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
+    hpp-core
+    hpp-universal-robot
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
+    description = "Classes for manipulation planning";
+    homepage = "https://github.com/humanoid-path-planner/hpp-manipulation";
+    changelog = "https://github.com/humanoid-path-planner/hpp-manipulation/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
