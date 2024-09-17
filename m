From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lammps: move to pkgs/by-name
Date: Tue, 17 Sep 2024 12:48:02 +0000
Message-ID: <342532.patch.4c7de259dc93@nixpkgs.nixlore.dev>
In-Reply-To: <342532@nixpkgs.nixlore.dev>
References: <342532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342532/commits/4c7de259dc93d5453e37886293197775c1753402
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../molecular-dynamics/lammps/default.nix     | 127 ------------------
 pkgs/by-name/la/lammps/package.nix            | 127 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 -
 3 files changed, 127 insertions(+), 131 deletions(-)
 delete mode 100644 pkgs/applications/science/molecular-dynamics/lammps/default.nix
 create mode 100644 pkgs/by-name/la/lammps/package.nix

diff --git a/pkgs/applications/science/molecular-dynamics/lammps/default.nix b/pkgs/applications/science/molecular-dynamics/lammps/default.nix
deleted file mode 100644
index 2a511cc75949..000000000000
--- a/pkgs/applications/science/molecular-dynamics/lammps/default.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  libpng,
-  gzip,
-  fftw,
-  blas,
-  lapack,
-  python3,
-  cmake,
-  autoAddDriverRunpath,
-  pkg-config,
-  # Available list of packages can be found near here:
-  #
-  # - https://github.com/lammps/lammps/blob/develop/cmake/CMakeLists.txt#L222
-  # - https://docs.lammps.org/Build_extras.html
-  packages ? {
-    ASPHERE = true;
-    BODY = true;
-    CLASS2 = true;
-    COLLOID = true;
-    COMPRESS = true;
-    CORESHELL = true;
-    DIPOLE = true;
-    GRANULAR = true;
-    KSPACE = true;
-    MANYBODY = true;
-    MC = true;
-    MISC = true;
-    MOLECULE = true;
-    OPT = true;
-    PERI = true;
-    QEQ = true;
-    REPLICA = true;
-    RIGID = true;
-    SHOCK = true;
-    ML-SNAP = true;
-    SRD = true;
-    REAXFF = true;
-    PYTHON = true;
-  },
-  # Extra cmakeFlags to add as "-D${attr}=${value}"
-  extraCmakeFlags ? { },
-  # Extra `buildInputs` - meant for packages that require more inputs
-  extraBuildInputs ? [ ],
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  # LAMMPS has weird versioning convention. Updates should go smoothly with:
-  # nix-update --commit lammps --version-regex 'stable_(.*)'
-  version = "29Aug2024";
-  pname = "lammps";
-
-  src = fetchFromGitHub {
-    owner = "lammps";
-    repo = "lammps";
-    rev = "stable_${finalAttrs.version}";
-    hash = "sha256-UySWbJPubl318IA2MeTrz3Ya+9YyVOeR/Fs4aYI1R2o=";
-  };
-  preConfigure = ''
-    cd cmake
-  '';
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    # Although not always needed, it is needed if cmakeFlags include
-    # GPU_API=cuda, and it doesn't users that don't enable the GPU package.
-    autoAddDriverRunpath
-  ];
-
-  passthru = {
-    # Remove these at some point - perhaps after release 23.11. See discussion at:
-    # https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1235459961
-    mpi = throw "`lammps-mpi.passthru.mpi` was removed in favor of `extraBuildInputs`";
-    inherit packages;
-    inherit extraCmakeFlags;
-    inherit extraBuildInputs;
-  };
-  cmakeFlags =
-    [
-      (lib.cmakeBool "BUILD_SHARED_LIBS" true)
-    ]
-    ++ (lib.mapAttrsToList (n: v: lib.cmakeBool "PKG_${n}" v) packages)
-    ++ (lib.mapAttrsToList (n: v: "-D${n}=${v}") extraCmakeFlags);
-
-  buildInputs = [
-    fftw
-    libpng
-    blas
-    lapack
-    gzip
-  ] ++ lib.optionals packages.PYTHON [ python3 ] ++ extraBuildInputs;
-
-  postInstall = ''
-    # For backwards compatibility
-    ln -s $out/bin/lmp $out/bin/lmp_serial
-    # Install vim and neovim plugin
-    install -Dm644 ../../tools/vim/lammps.vim $out/share/vim-plugins/lammps/syntax/lammps.vim
-    install -Dm644 ../../tools/vim/filetype.vim $out/share/vim-plugins/lammps/ftdetect/lammps.vim
-    mkdir -p $out/share/nvim
-    ln -s $out/share/vim-plugins/lammps $out/share/nvim/site
-  '';
-
-  meta = {
-    description = "Classical Molecular Dynamics simulation code";
-    longDescription = ''
-      LAMMPS is a classical molecular dynamics simulation code designed to
-      run efficiently on parallel computers. It was developed at Sandia
-      National Laboratories, a US Department of Energy facility, with
-      funding from the DOE. It is an open-source code, distributed freely
-      under the terms of the GNU Public License (GPL).
-    '';
-    homepage = "https://www.lammps.org";
-    license = lib.licenses.gpl2Only;
-    platforms = lib.platforms.linux;
-    # compiling lammps with 64 bit support blas and lapack might cause runtime
-    # segfaults. In anycase both blas and lapack should have the same #bits
-    # support.
-    broken = (blas.isILP64 && lapack.isILP64);
-    maintainers = with lib.maintainers; [
-      costrouc
-      doronbehar
-    ];
-    mainProgram = "lmp";
-  };
-})
diff --git a/pkgs/by-name/la/lammps/package.nix b/pkgs/by-name/la/lammps/package.nix
new file mode 100644
index 000000000000..2a511cc75949
--- /dev/null
+++ b/pkgs/by-name/la/lammps/package.nix
@@ -0,0 +1,127 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libpng,
+  gzip,
+  fftw,
+  blas,
+  lapack,
+  python3,
+  cmake,
+  autoAddDriverRunpath,
+  pkg-config,
+  # Available list of packages can be found near here:
+  #
+  # - https://github.com/lammps/lammps/blob/develop/cmake/CMakeLists.txt#L222
+  # - https://docs.lammps.org/Build_extras.html
+  packages ? {
+    ASPHERE = true;
+    BODY = true;
+    CLASS2 = true;
+    COLLOID = true;
+    COMPRESS = true;
+    CORESHELL = true;
+    DIPOLE = true;
+    GRANULAR = true;
+    KSPACE = true;
+    MANYBODY = true;
+    MC = true;
+    MISC = true;
+    MOLECULE = true;
+    OPT = true;
+    PERI = true;
+    QEQ = true;
+    REPLICA = true;
+    RIGID = true;
+    SHOCK = true;
+    ML-SNAP = true;
+    SRD = true;
+    REAXFF = true;
+    PYTHON = true;
+  },
+  # Extra cmakeFlags to add as "-D${attr}=${value}"
+  extraCmakeFlags ? { },
+  # Extra `buildInputs` - meant for packages that require more inputs
+  extraBuildInputs ? [ ],
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  # LAMMPS has weird versioning convention. Updates should go smoothly with:
+  # nix-update --commit lammps --version-regex 'stable_(.*)'
+  version = "29Aug2024";
+  pname = "lammps";
+
+  src = fetchFromGitHub {
+    owner = "lammps";
+    repo = "lammps";
+    rev = "stable_${finalAttrs.version}";
+    hash = "sha256-UySWbJPubl318IA2MeTrz3Ya+9YyVOeR/Fs4aYI1R2o=";
+  };
+  preConfigure = ''
+    cd cmake
+  '';
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    # Although not always needed, it is needed if cmakeFlags include
+    # GPU_API=cuda, and it doesn't users that don't enable the GPU package.
+    autoAddDriverRunpath
+  ];
+
+  passthru = {
+    # Remove these at some point - perhaps after release 23.11. See discussion at:
+    # https://github.com/NixOS/nixpkgs/pull/238771#discussion_r1235459961
+    mpi = throw "`lammps-mpi.passthru.mpi` was removed in favor of `extraBuildInputs`";
+    inherit packages;
+    inherit extraCmakeFlags;
+    inherit extraBuildInputs;
+  };
+  cmakeFlags =
+    [
+      (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    ]
+    ++ (lib.mapAttrsToList (n: v: lib.cmakeBool "PKG_${n}" v) packages)
+    ++ (lib.mapAttrsToList (n: v: "-D${n}=${v}") extraCmakeFlags);
+
+  buildInputs = [
+    fftw
+    libpng
+    blas
+    lapack
+    gzip
+  ] ++ lib.optionals packages.PYTHON [ python3 ] ++ extraBuildInputs;
+
+  postInstall = ''
+    # For backwards compatibility
+    ln -s $out/bin/lmp $out/bin/lmp_serial
+    # Install vim and neovim plugin
+    install -Dm644 ../../tools/vim/lammps.vim $out/share/vim-plugins/lammps/syntax/lammps.vim
+    install -Dm644 ../../tools/vim/filetype.vim $out/share/vim-plugins/lammps/ftdetect/lammps.vim
+    mkdir -p $out/share/nvim
+    ln -s $out/share/vim-plugins/lammps $out/share/nvim/site
+  '';
+
+  meta = {
+    description = "Classical Molecular Dynamics simulation code";
+    longDescription = ''
+      LAMMPS is a classical molecular dynamics simulation code designed to
+      run efficiently on parallel computers. It was developed at Sandia
+      National Laboratories, a US Department of Energy facility, with
+      funding from the DOE. It is an open-source code, distributed freely
+      under the terms of the GNU Public License (GPL).
+    '';
+    homepage = "https://www.lammps.org";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.linux;
+    # compiling lammps with 64 bit support blas and lapack might cause runtime
+    # segfaults. In anycase both blas and lapack should have the same #bits
+    # support.
+    broken = (blas.isILP64 && lapack.isILP64);
+    maintainers = with lib.maintainers; [
+      costrouc
+      doronbehar
+    ];
+    mainProgram = "lmp";
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3cba16c1aa9f..ea232b362614 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36556,10 +36556,6 @@ with pkgs;
 
   dl-poly-classic-mpi = callPackage ../applications/science/molecular-dynamics/dl-poly-classic { };
 
-  lammps = callPackage ../applications/science/molecular-dynamics/lammps {
-    fftw = fftw;
-  };
-
   lammps-mpi = lowPrio (lammps.override {
     extraBuildInputs = [
       mpi
