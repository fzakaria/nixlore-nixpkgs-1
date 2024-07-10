From: "Matias Zwinger" <matias.zwinger@csc.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] parmmg: init at 1.4.0-unstable-2024-04-22
Date: Wed, 10 Jul 2024 09:27:26 +0000
Message-ID: <326074.patch.c64af83ee048@nixpkgs.nixlore.dev>
In-Reply-To: <326074@nixpkgs.nixlore.dev>
References: <326074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326074/commits/c64af83ee048027740fc89cda8000a804287dfe2
X-GitHub-Login: mk3z
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parmmg/package.nix | 59 ++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/pa/parmmg/package.nix

diff --git a/pkgs/by-name/pa/parmmg/package.nix b/pkgs/by-name/pa/parmmg/package.nix
new file mode 100644
index 000000000000..529acf6828a9
--- /dev/null
+++ b/pkgs/by-name/pa/parmmg/package.nix
@@ -0,0 +1,59 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  cmake,
+  gfortran,
+  perl,
+  mpi,
+  metis,
+  mmg,
+}:
+stdenv.mkDerivation {
+  pname = "parmmg";
+  version = "1.4.0-unstable-2024-04-22";
+
+  src = fetchFromGitHub {
+    owner = "MmgTools";
+    repo = "ParMmg";
+    rev = "f8a5338ea1bb2c778bfb4559c2c3974ba15b4730";
+    hash = "sha256-ieFHREAVeD7IwDUCtsMG5UKxahxM+wzNCAqCOHIHwu8=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    mpi
+    perl
+  ];
+
+  buildInputs = [
+    mpi
+    metis
+    mmg
+  ];
+
+  strictDeps = true;
+
+  preConfigure = ''
+    patchShebangs --build ./
+  '';
+
+  cmakeFlags = [
+    "-DBUILD_SHARED_LIBS:BOOL=TRUE"
+    "-DDOWNLOAD_MMG=OFF"
+    "-DDOWNLOAD_METIS=OFF"
+    "-Wno-dev"
+  ];
+
+  meta = with lib; {
+    description = "Distributed parallelization of 3D volume mesh adaptation";
+    homepage = "http://www.mmgtools.org/";
+    platforms = platforms.unix;
+    license = licenses.lgpl3Plus;
+    maintainers = with maintainers; [ mkez ];
+  };
+}
