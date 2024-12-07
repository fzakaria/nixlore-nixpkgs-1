From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/21] hpp-toppra: init at 9.0.2
Date: Sat, 07 Dec 2024 22:26:27 +0000
Message-ID: <362956.patch.f4bb1634e537@nixpkgs.nixlore.dev>
In-Reply-To: <362956@nixpkgs.nixlore.dev>
References: <362956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362956/commits/f4bb1634e537638e1efec554ccce98470fa6603f
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hp/hpp-toppra/package.nix | 74 ++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix     |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/by-name/hp/hpp-toppra/package.nix

diff --git a/pkgs/by-name/hp/hpp-toppra/package.nix b/pkgs/by-name/hp/hpp-toppra/package.nix
new file mode 100644
index 000000000000..12fc4354a3f4
--- /dev/null
+++ b/pkgs/by-name/hp/hpp-toppra/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  hpp-core,
+  hpp-manipulation,
+
+  # buildInputs
+  jrl-cmakemodules,
+  python3Packages,
+  toppra,
+
+  # checkInputs
+  catch2_3,
+
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "hpp-toppra";
+  version = "9.0.2";
+
+  src = fetchFromGitHub {
+    owner = "humanoid-path-planner";
+    repo = "hpp-toppra";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ecWv5LOXZcP+VUl11gR3nI+jV2jDoNknORJREJOAGJw=";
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
+    hpp-core
+    hpp-manipulation
+    python3Packages.boost
+    python3Packages.eigenpy
+    python3Packages.numpy
+    python3Packages.hpp-python
+    toppra
+  ];
+
+  checkInputs = [
+    catch2_3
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
+    description = "Integration of TOPPRA algorithm in HPP";
+    homepage = "https://github.com/humanoid-path-planner/hpp-toppra";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ nim65s ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c30a3a84dae2..fc8582bd78ec 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7742,6 +7742,8 @@ self: super: with self; {
     }
   );
 
+  hpp-toppra = toPythonModule (pkgs.hpp-toppra.override { python3Packages = self; });
+
   hpp-tutorial = toPythonModule (pkgs.hpp-tutorial.override { python3Packages = self; });
 
   hpp-universal-robot = toPythonModule (
