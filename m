From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] osqp-eigen: init at 0.8.1
Date: Mon, 26 Aug 2024 23:27:28 +0000
Message-ID: <337587.patch.689d25d9638a@nixpkgs.nixlore.dev>
In-Reply-To: <337587@nixpkgs.nixlore.dev>
References: <337587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337587/commits/689d25d9638a45644ba5ad24e075a6e39e293ca4
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osqp-eigen/package.nix | 44 ++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)
 create mode 100644 pkgs/by-name/os/osqp-eigen/package.nix

diff --git a/pkgs/by-name/os/osqp-eigen/package.nix b/pkgs/by-name/os/osqp-eigen/package.nix
new file mode 100644
index 000000000000..935bb0bfa659
--- /dev/null
+++ b/pkgs/by-name/os/osqp-eigen/package.nix
@@ -0,0 +1,44 @@
+{
+  catch2,
+  cmake,
+  eigen,
+  fetchFromGitHub,
+  lib,
+  osqp,
+  stdenv,
+  valgrind,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "osqp-eigen";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "robotology";
+    repo = "osqp-eigen";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-mN9oU+qXm+Kob8M4rtxv4qNSbXlFCqpN+s8dHedU8Mo=";
+  };
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" true)
+    (lib.cmakeBool "OSQPEIGEN_RUN_Valgrind_tests" stdenv.isLinux)
+  ];
+
+  nativeBuildInputs = [ cmake ];
+  propagatedBuildInputs = [
+    eigen
+    osqp
+  ];
+  checkInputs = [ catch2 ];
+  nativeCheckInputs = lib.optional stdenv.isLinux valgrind;
+
+  doCheck = true;
+
+  meta = {
+    description = "Simple Eigen-C++ wrapper for OSQP library";
+    homepage = "https://github.com/robotology/osqp-eigen";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
