From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/21] hpp-constraints: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:13 +0000
Message-ID: <362956.patch.8bcbf41d281c@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/8bcbf41d281c08bcae173cd7c453668697d01d99
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-constraints/package.nix | 79 +++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-constraints/package.nix

diff --git a/pkgs/by-name/hp/hpp-constraints/package.nix b/pkgs/by-name/hp/hpp-constraints/package.nix
new file mode 100644
index 000000000000..376a51e40236
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-constraints/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # buildInputs
+  jrl-cmakemodules,
+
+  # propagatedBuildInputs
+  hpp-pinocchio,
+  hpp-statistics,
+  qpoases,
+
+  # nativeCheckInputs
+  ctestCheckHook,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-constraints";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-constraints";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-dEnbNDo5OeJDHM3bpfAeXcLTsfPQbag5iLOAXh7rTFQ=";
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
+    hpp-pinocchio
+    hpp-statistics
+    qpoases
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
+  doCheck = true;
+
+  disabledTests = [
+    # numerical issue
+    "test-jacobians"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "solver-by-substitution'"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Definition of basic geometric constraints for motion planning";
+    homepage = "https://github.com/humanoid-path-planner/hpp-constraints";
+    changelog = "https://github.com/humanoid-path-planner/hpp-constraints/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
