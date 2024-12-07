From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] hpp-pinocchio: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:10 +0000
Message-ID: <362956.patch.93da61b88a2c@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/93da61b88a2c62fbf7c8ff5c625a6337a82561be
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-pinocchio/package.nix | 78 +++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-pinocchio/package.nix

diff --git a/pkgs/by-name/hp/hpp-pinocchio/package.nix b/pkgs/by-name/hp/hpp-pinocchio/package.nix
new file mode 100644
index 000000000000..db1f9f6581a5
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-pinocchio/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # buildInputs
+  jrl-cmakemodules,
+
+  # propagatedBuildInputs
+  example-robot-data,
+  hpp-environments,
+  hpp-util,
+  pinocchio,
+
+  # nativeCheckInputs
+  ctestCheckHook,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-pinocchio";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-pinocchio";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tsRw3AFH8Jn3xYGY/g63DxdCbgFaQaNnTuJLRmFgTWM=";
+  };
+
+  outputs = [
+    "out"
+    "doc"
+  ];
+
+  buildInputs = [
+    jrl-cmakemodules
+  ];
+
+  nativeBuildInputs = jrl-cmakemodules.docsNativeBuildInputs;
+
+  propagatedBuildInputs = [
+    example-robot-data
+    hpp-environments
+    hpp-util
+    pinocchio
+  ];
+
+  nativeCheckInputs = [
+    ctestCheckHook
+  ];
+
+  cmakeFlags = jrl-cmakemodules.docsCmakeFlags ++ [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
+  ];
+
+  disabledTests = [
+    # boost serialization issue
+    "device"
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
+    description = "Wrapping of Pinocchio library into HPP";
+    homepage = "https://github.com/humanoid-path-planner/hpp-pinocchio";
+    changelog = "https://github.com/humanoid-path-planner/hpp-pinocchio/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
