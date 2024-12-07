From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/21] hpp-affordance: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:25 +0000
Message-ID: <362956.patch.dc51e7466056@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/dc51e74660567c088043d4a851648e5433e7cfe1
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-affordance/package.nix | 60 ++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-affordance/package.nix

diff --git a/pkgs/by-name/hp/hpp-affordance/package.nix b/pkgs/by-name/hp/hpp-affordance/package.nix
new file mode 100644
index 000000000000..0ef73d38490c
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-affordance/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitHub,
+  stdenv,
+
+  # buildInputs
+  jrl-cmakemodules,
+
+  # propagatedBuildInputs
+  coal,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-affordance";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-affordance";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gh1ko4WprJsr/fYt/H5xvIYUVND0QgF5Y6YignIAmCM=";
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
+    coal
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
+    description = "Implements affordance extraction for multi-contact planning";
+    homepage = "https://github.com/humanoid-path-planner/hpp-affordance";
+    changelog = "https://github.com/humanoid-path-planner/hpp-affordance/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.nim65s ];
+    platforms = lib.platforms.unix;
+  };
+})
