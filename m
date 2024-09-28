From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pdi: init at 1.7.1
Date: Sat, 28 Sep 2024 00:16:17 +0000
Message-ID: <344977.patch.2f48c24c6484@nixpkgs.nixlore.dev>
In-Reply-To: <344977@nixpkgs.nixlore.dev>
References: <344977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344977/commits/2f48c24c648476c53f1940209b0588fe96dbfe6c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: theabm <andres_bermeo@outlook.com>
---
 pkgs/by-name/pd/pdi/package.nix | 88 +++++++++++++++++++++++++++++++++
 1 file changed, 88 insertions(+)
 create mode 100644 pkgs/by-name/pd/pdi/package.nix

diff --git a/pkgs/by-name/pd/pdi/package.nix b/pkgs/by-name/pd/pdi/package.nix
new file mode 100644
index 000000000000..7159af6a03ae
--- /dev/null
+++ b/pkgs/by-name/pd/pdi/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+
+  # nativeBuildInputs
+  python3,
+  cmake,
+  gfortran,
+  pkg-config,
+  hdf5-mpi,
+  zpp,
+
+  # buildInputs
+  gbenchmark,
+  libyaml,
+  mpi,
+  spdlog,
+
+  # passthru
+  nix-update-script,
+  testers,
+  pdi,
+}:
+let
+  python = python3.withPackages (
+    p: with p; [
+      distutils
+      setuptools
+    ]
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "pdi";
+  version = "1.7.1";
+
+  src = fetchFromGitHub {
+    owner = "pdidev";
+    repo = "pdi";
+    rev = "refs/tags/${version}-gh";
+    hash = "sha256-VTbXsUUJb/6zNyn4QXNHajgzzgjSwdW/d+bTSDcpRaE=";
+  };
+
+  # Current hdf5 version in nixpkgs is 1.14.4.3 which is 4 numbers long and doesn't match the 3 number regex. :')
+  # Patch it to make it match a 4 number-long version.
+  postPatch = ''
+    substituteInPlace plugins/decl_hdf5/cmake/FindHDF5.cmake \
+      --replace-fail '"H5_VERSION[ \t]+\"([0-9]+\\.[0-9]+\\.[0-9]+)' '"H5_VERSION[ \t]+\"([0-9]+\\.[0-9]+\\.[0-9]+\\.[0-9]+)'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    pkg-config
+    python
+    hdf5-mpi
+    zpp
+  ];
+
+  buildInputs = [
+    gbenchmark
+    hdf5-mpi
+    libyaml
+    mpi
+    spdlog
+  ];
+
+  cmakeFlags = [
+    # Force using nix gbenchmark instead of vendored version
+    "-DUSE_benchmark=SYSTEM"
+  ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = pdi;
+      command = "pdirun";
+    };
+  };
+
+  meta = {
+    description = "PDI supports loose coupling of simulation codes with data handling libraries";
+    homepage = "https://pdi.dev/master/";
+    license = lib.licenses.bsd3;
+    mainProgram = "pdirun";
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
