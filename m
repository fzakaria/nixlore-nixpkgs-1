From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnetcdf: init at 1.14.0
Date: Tue, 04 Mar 2025 07:05:48 +0000
Message-ID: <386926.patch.6b8dd0cf7bc3@nixpkgs.nixlore.dev>
In-Reply-To: <386926@nixpkgs.nixlore.dev>
References: <386926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386926/commits/6b8dd0cf7bc372da209c50f58dd887cc2d0977c6
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pn/pnetcdf/package.nix | 77 +++++++++++++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/by-name/pn/pnetcdf/package.nix

diff --git a/pkgs/by-name/pn/pnetcdf/package.nix b/pkgs/by-name/pn/pnetcdf/package.nix
new file mode 100644
index 000000000000..53fa55aaad50
--- /dev/null
+++ b/pkgs/by-name/pn/pnetcdf/package.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gfortran,
+  autoreconfHook,
+  perl,
+  mpi,
+  mpiCheckPhaseHook,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pnetcdf";
+  version = "1.14.0";
+
+  src = fetchFromGitHub {
+    owner = "Parallel-NetCDF";
+    repo = "PnetCDF";
+    tag = "checkpoint.${finalAttrs.version}";
+    hash = "sha256-Zyhzyvdh9Pf5GkcJW3duGgI6m3Dy0RR5B9YtA83Hpr4=";
+  };
+
+  nativeBuildInputs = [
+    perl
+    autoreconfHook
+    gfortran
+  ];
+
+  buildInputs = [ mpi ];
+
+  postPatch = ''
+    patchShebangs src/binding/f77/buildiface
+  '';
+
+  doCheck = true;
+
+  nativeCheckInputs = [ mpiCheckPhaseHook ];
+
+  checkTarget = lib.concatStringsSep " " [
+    # build all test programs (build only, no run)
+    "tests"
+    # run sequential test programs
+    "check"
+    # run parallel test programs on 3,4,6,8 MPI processes
+    "ptests"
+  ];
+
+  # cannot do parallel check otherwise failed
+  enableParallelChecking = false;
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "checkpoint.";
+  };
+
+  meta = {
+    homepage = "https://parallel-netcdf.github.io/";
+    license = with lib.licenses; [
+      # Files: *
+      # Copyright: (c) 2003 Northwestern University and Argonne National Laboratory
+      bsd3
+
+      # Files: src/drivers/common/utf8proc.c
+      # Copyright: (c) 2006-2007 Jan Behrens, FlexiGuided GmbH, Berlin
+      mit
+
+      # Files: src/drivers/common/utf8proc_data.c
+      # Copyright: 1991-2007 Unicode, Inc.
+      unicode-30
+    ];
+    description = "Parallel I/O Library for NetCDF File Access";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
