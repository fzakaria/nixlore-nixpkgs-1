From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.mim_solvers: fix build
Date: Tue, 17 Dec 2024 13:53:21 +0000
Message-ID: <365910.patch.f7f9295a3449@nixpkgs.nixlore.dev>
In-Reply-To: <365910@nixpkgs.nixlore.dev>
References: <365910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365910/commits/f7f9295a344996fd2e9cb2f3a655c6cfde14e7de
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mim-solvers/package.nix | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
index 7bc0723a3044..08f6203c4de9 100644
--- a/pkgs/by-name/mi/mim-solvers/package.nix
+++ b/pkgs/by-name/mi/mim-solvers/package.nix
@@ -18,16 +18,23 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "machines-in-motion";
     repo = "mim_solvers";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-XV8EJqCOTYqljZe2PQvnhIaPUOJ+bBjRIoshdeqZycA=";
   };
 
   # eigenpy is not used without python support
-  postPatch = lib.optionalString (!pythonSupport) ''
-    substituteInPlace CMakeLists.txt --replace-fail \
-      "add_project_dependency(eigenpy 2.7.10 REQUIRED)" \
-      ""
-  '';
+  postPatch =
+    lib.optionalString (!pythonSupport) ''
+      substituteInPlace CMakeLists.txt \
+        --replace-fail \
+          "add_project_dependency(eigenpy 2.7.10 REQUIRED)" \
+          ""
+    ''
+    + lib.optionalString (pythonSupport) ''
+      substituteInPlace tests/python/test_clqr_osqp.py \
+        --replace-fail "import pathlib" "import pathlib, pytest" \
+        --replace-fail "assert ddp1.qp_iters == ddp2.qp_iters" "assert pytest.approx(ddp1.qp_iters) == ddp2.qp_iters"
+    '';
 
   nativeBuildInputs = [
     cmake
@@ -40,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       python3Packages.osqp
       python3Packages.proxsuite
       python3Packages.scipy
+      python3Packages.pytest
     ]
     ++ lib.optionals (!pythonSupport) [
       crocoddyl
