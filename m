From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openroad: move to by-name
Date: Thu, 10 Apr 2025 07:12:52 +0000
Message-ID: <397602.patch.6c11654908e9@nixpkgs.nixlore.dev>
In-Reply-To: <397602@nixpkgs.nixlore.dev>
References: <397602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397602/commits/6c11654908e9ea39f0c185f1ec3e36e8ab53f487
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/electronics/openroad/default.nix  | 147 ------------------
 pkgs/by-name/op/openroad/package.nix          | 147 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 147 insertions(+), 149 deletions(-)
 delete mode 100644 pkgs/applications/science/electronics/openroad/default.nix
 create mode 100644 pkgs/by-name/op/openroad/package.nix

diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
deleted file mode 100644
index ef9db55ef3f5..000000000000
--- a/pkgs/applications/science/electronics/openroad/default.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  bison,
-  cmake,
-  doxygen,
-  flex,
-  git,
-  python3,
-  swig,
-  boost186, # 1.87.0 broken https://github.com/boostorg/asio/issues/442
-  cbc, # for clp
-  cimg,
-  clp, # for or-tools
-  cudd,
-  eigen,
-  gtest,
-  glpk,
-  lcov,
-  lemon-graph,
-  libsForQt5,
-  libjpeg,
-  or-tools,
-  pcre,
-  pkg-config,
-  re2, # for or-tools
-  readline,
-  spdlog,
-  tcl,
-  tclPackages,
-  xorg,
-  yosys,
-  zlib,
-  llvmPackages,
-  stdenv,
-}:
-
-let
-  or-tools-static = or-tools.overrideAttrs (oldAttrs: {
-    cmakeFlags = oldAttrs.cmakeFlags ++ [
-      # https://github.com/google/or-tools/issues/3709
-      "-DBUILD_SHARED_LIBS=OFF"
-    ];
-  });
-in
-mkDerivation rec {
-  pname = "openroad";
-  version = "2.0-unstable-2025-03-01";
-
-  src = fetchFromGitHub {
-    owner = "The-OpenROAD-Project";
-    repo = "OpenROAD";
-    rev = "e794373d44ac5421f0633d8dda7e5c59e8fe79bf";
-    fetchSubmodules = true;
-    hash = "sha256-a/X4FHkbiqHeblse2ZkLT56gYP+LCrAIZVCdsWF59jM=";
-  };
-
-  nativeBuildInputs = [
-    bison
-    cmake
-    doxygen
-    flex
-    git
-    gtest
-    pkg-config
-    swig
-  ];
-
-  buildInputs = [
-    boost186
-    cbc
-    cimg
-    clp
-    cudd
-    eigen
-    glpk
-    lcov
-    lemon-graph
-    libjpeg
-    or-tools-static
-    pcre
-    python3
-    libsForQt5.qtbase
-    libsForQt5.qtcharts
-    libsForQt5.qtsvg
-    libsForQt5.qtdeclarative
-    re2
-    readline
-    spdlog
-    tcl
-    tclPackages.tclreadline
-    yosys
-    xorg.libX11
-    zlib
-  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
-
-  postPatch = ''
-    patchShebangs --build etc/find_messages.py
-    # Disable two tests that are failing curently.
-    sed 's/^.*partition_gcd/# \0/g' -i src/par/test/CMakeLists.txt
-  '';
-
-  cmakeFlags =
-    [
-      "-DENABLE_TESTS=ON"
-      "-DUSE_SYSTEM_BOOST=ON"
-      "-DUSE_SYSTEM_ABC=OFF"
-      "-DABC_SKIP_TESTS=ON" # it attempts to download gtest
-      "-DUSE_SYSTEM_OPENSTA=OFF"
-      "-DOPENROAD_VERSION=${version}_${src.rev}"
-      "-DCMAKE_RULE_MESSAGES=OFF"
-      "-DTCL_HEADER=${tcl}/include/tcl.h"
-      "-DTCL_LIBRARY=${tcl}/lib/libtcl${stdenv.hostPlatform.extensions.sharedLibrary}"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "-DCMAKE_CXX_FLAGS=-DBOOST_STACKTRACE_GNU_SOURCE_NOT_REQUIRED"
-    ];
-
-  # Resynthesis needs access to the Yosys binaries.
-  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ yosys ]}" ];
-
-  # Upstream uses vendored package versions for some dependencies, so regression testing is prudent
-  # to see if there are any breaking changes in unstable that should be vendored as well.
-  doCheck = !stdenv.hostPlatform.isDarwin; # it seems to hang on darwin
-  checkPhase = ''
-    make test
-    ../test/regression
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    $out/bin/openroad -version
-    $out/bin/sta -version
-  '';
-
-  meta = with lib; {
-    description = "OpenROAD's unified application implementing an RTL-to-GDS flow";
-    homepage = "https://theopenroadproject.org";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [
-      trepetti
-      hzeller
-    ];
-    platforms = platforms.linux ++ platforms.darwin;
-  };
-}
diff --git a/pkgs/by-name/op/openroad/package.nix b/pkgs/by-name/op/openroad/package.nix
new file mode 100644
index 000000000000..98e2bee74f38
--- /dev/null
+++ b/pkgs/by-name/op/openroad/package.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  fetchFromGitHub,
+  bison,
+  cmake,
+  doxygen,
+  flex,
+  git,
+  python3,
+  swig,
+  boost186, # 1.87.0 broken https://github.com/boostorg/asio/issues/442
+  cbc, # for clp
+  cimg,
+  clp, # for or-tools
+  cudd,
+  eigen,
+  gtest,
+  glpk,
+  lcov,
+  lemon-graph,
+  libsForQt5,
+  libjpeg,
+  or-tools,
+  pcre,
+  pkg-config,
+  re2, # for or-tools
+  readline,
+  spdlog,
+  tcl,
+  tclPackages,
+  xorg,
+  yosys,
+  zlib,
+  llvmPackages,
+  stdenv,
+}:
+
+let
+  or-tools-static = or-tools.overrideAttrs (oldAttrs: {
+    cmakeFlags = oldAttrs.cmakeFlags ++ [
+      # https://github.com/google/or-tools/issues/3709
+      "-DBUILD_SHARED_LIBS=OFF"
+    ];
+  });
+in
+stdenv.mkDerivation rec {
+  pname = "openroad";
+  version = "2.0-unstable-2025-03-01";
+
+  src = fetchFromGitHub {
+    owner = "The-OpenROAD-Project";
+    repo = "OpenROAD";
+    rev = "e794373d44ac5421f0633d8dda7e5c59e8fe79bf";
+    fetchSubmodules = true;
+    hash = "sha256-a/X4FHkbiqHeblse2ZkLT56gYP+LCrAIZVCdsWF59jM=";
+  };
+
+  nativeBuildInputs = [
+    bison
+    cmake
+    doxygen
+    flex
+    git
+    gtest
+    pkg-config
+    swig
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    boost186
+    cbc
+    cimg
+    clp
+    cudd
+    eigen
+    glpk
+    lcov
+    lemon-graph
+    libjpeg
+    or-tools-static
+    pcre
+    python3
+    libsForQt5.qtbase
+    libsForQt5.qtcharts
+    libsForQt5.qtsvg
+    libsForQt5.qtdeclarative
+    re2
+    readline
+    spdlog
+    tcl
+    tclPackages.tclreadline
+    yosys
+    xorg.libX11
+    zlib
+  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvmPackages.openmp ];
+
+  postPatch = ''
+    patchShebangs --build etc/find_messages.py
+    # Disable two tests that are failing curently.
+    sed 's/^.*partition_gcd/# \0/g' -i src/par/test/CMakeLists.txt
+  '';
+
+  cmakeFlags =
+    [
+      "-DENABLE_TESTS=ON"
+      "-DUSE_SYSTEM_BOOST=ON"
+      "-DUSE_SYSTEM_ABC=OFF"
+      "-DABC_SKIP_TESTS=ON" # it attempts to download gtest
+      "-DUSE_SYSTEM_OPENSTA=OFF"
+      "-DOPENROAD_VERSION=${version}_${src.rev}"
+      "-DCMAKE_RULE_MESSAGES=OFF"
+      "-DTCL_HEADER=${tcl}/include/tcl.h"
+      "-DTCL_LIBRARY=${tcl}/lib/libtcl${stdenv.hostPlatform.extensions.sharedLibrary}"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      "-DCMAKE_CXX_FLAGS=-DBOOST_STACKTRACE_GNU_SOURCE_NOT_REQUIRED"
+    ];
+
+  # Resynthesis needs access to the Yosys binaries.
+  qtWrapperArgs = [ "--prefix PATH : ${lib.makeBinPath [ yosys ]}" ];
+
+  # Upstream uses vendored package versions for some dependencies, so regression testing is prudent
+  # to see if there are any breaking changes in unstable that should be vendored as well.
+  doCheck = !stdenv.hostPlatform.isDarwin; # it seems to hang on darwin
+  checkPhase = ''
+    make test
+    ../test/regression
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    $out/bin/openroad -version
+    $out/bin/sta -version
+  '';
+
+  meta = with lib; {
+    description = "OpenROAD's unified application implementing an RTL-to-GDS flow";
+    homepage = "https://theopenroadproject.org";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [
+      trepetti
+      hzeller
+    ];
+    platforms = platforms.linux ++ platforms.darwin;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 079d5f75203f..c7986003936d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18505,8 +18505,6 @@ with pkgs;
     qcsxcad = libsForQt5.qcsxcad;
   };
 
-  openroad = libsForQt5.callPackage ../applications/science/electronics/openroad { };
-
   qucs-s = qt6Packages.callPackage ../applications/science/electronics/qucs-s { };
 
   xyce = callPackage ../applications/science/electronics/xyce { };
