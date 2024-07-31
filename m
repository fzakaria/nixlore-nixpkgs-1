From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] spral: init at 2024.05.08
Date: Wed, 31 Jul 2024 17:47:59 +0000
Message-ID: <331343.patch.e006f8483ebe@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343/commits/e006f8483ebec4170f15431df4fcb2d04970efc3
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spral/package.nix | 65 +++++++++++++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/sp/spral/package.nix

diff --git a/pkgs/by-name/sp/spral/package.nix b/pkgs/by-name/sp/spral/package.nix
new file mode 100644
index 000000000000..720f0137338b
--- /dev/null
+++ b/pkgs/by-name/sp/spral/package.nix
@@ -0,0 +1,65 @@
+{
+  blas,
+  fetchFromGitHub,
+  gfortran,
+  lapack,
+  lib,
+  llvmPackages,
+  meson,
+  metis,
+  ninja,
+  stdenv,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "spral";
+  version = "2024.05.08";
+
+  src = fetchFromGitHub {
+    owner = "ralna";
+    repo = "spral";
+    rev = "v${version}";
+    hash = "sha256-1CdRwQ0LQrYcXvoGtGxR9Ug3Q2N4skXq8z+LdNpv8p4=";
+  };
+
+  postPatch =
+    ''
+      # Skipped test: ssidst
+      # hwloc/linux: failed to find sysfs cpu topology directory, aborting linux discovery.
+      substituteInPlace tests/meson.build --replace-fail \
+        "subdir('ssids')" \
+        ""
+    ''
+    + lib.optionalString stdenv.isDarwin ''
+      # Skipped test: lsmrt, segfault
+      substituteInPlace tests/meson.build --replace-fail \
+        "['lsmrt', files('lsmr.f90')]," \
+        ""
+    '';
+
+  nativeBuildInputs = [
+    gfortran
+    meson
+    ninja
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+    metis
+  ] ++ lib.optionals stdenv.isDarwin [ llvmPackages.openmp ];
+
+  mesonFlags = [ (lib.mesonBool "tests" true) ];
+
+  LDFLAGS = lib.optionals stdenv.isDarwin [ "-lomp" ];
+
+  doCheck = true;
+
+  meta = {
+    description = "Sparse Parallel Robust Algorithms Library";
+    homepage = "https://github.com/ralna/spral";
+    changelog = "https://github.com/ralna/spral/blob/${src.rev}/ChangeLog";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
