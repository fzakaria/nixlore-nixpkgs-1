From: "Steffen Vogel" <post@steffenvogel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] ethercat: refactor common attributes into separate derivation
Date: Tue, 09 Apr 2024 22:49:04 +0000
Message-ID: <302959.patch.e792a4370cc0@nixpkgs.nixlore.dev>
In-Reply-To: <302959@nixpkgs.nixlore.dev>
References: <302959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302959/commits/e792a4370cc0140573d19c4013ce7b375f464d10
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reduces duplication between the userspace and kernel module
by basing both derivation on a common one. Userspace and kernel
module derivations are now overriding their specific changes.
---
 pkgs/by-name/et/ethercat/common.nix  |  60 +++++++++
 pkgs/by-name/et/ethercat/kernel.nix  |  94 +++++---------
 pkgs/by-name/et/ethercat/package.nix | 184 ++++++++++++---------------
 3 files changed, 174 insertions(+), 164 deletions(-)
 create mode 100644 pkgs/by-name/et/ethercat/common.nix

diff --git a/pkgs/by-name/et/ethercat/common.nix b/pkgs/by-name/et/ethercat/common.nix
new file mode 100644
index 000000000000..829786a1ae5d
--- /dev/null
+++ b/pkgs/by-name/et/ethercat/common.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  fetchFromGitLab,
+  stdenv,
+  gitUpdater,
+  autoreconfHook,
+  pkg-config,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ethercat";
+  version = "1.6.2";
+
+  src = fetchFromGitLab {
+    owner = "etherlab.org";
+    repo = "ethercat";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-NgRyvNvHy04jr7ieOscBYULRdWJ7YuHbuYbRrSfXYRU=";
+    fetchSubmodules = true;
+    leaveDotGit = true;
+  };
+
+  configureFlags = [
+    # Features
+    "--enable-eoe=yes"
+    "--enable-cycles=yes"
+    "--enable-rtmutex=yes"
+    "--enable-hrtimer=yes"
+    "--enable-regalias=yes"
+    "--enable-refclkop=yes"
+    "--enable-tty=no" # Is broken in Kernel 6.6
+    "--enable-wildcards"
+
+    # Debugging
+    "--enable-debug-if=yes"
+    "--enable-debug-ring=no" # Is broken
+
+    # Devices
+    "--enable-generic"
+    "--enable-ccat"
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  enableParallelBuilding = true;
+  separateDebugInfo = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    description = "IgH EtherCAT Master for Linux";
+    homepage = "https://etherlab.org/ethercat";
+    changelog = "https://gitlab.com/etherlab.org/ethercat/-/blob/1.6-devel/NEWS";
+    license = lib.licenses.gpl2Plus;
+    maintainers = [ lib.maintainers.stv0g ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/et/ethercat/kernel.nix b/pkgs/by-name/et/ethercat/kernel.nix
index 5a4dc072329a..02e4c8c87502 100644
--- a/pkgs/by-name/et/ethercat/kernel.nix
+++ b/pkgs/by-name/et/ethercat/kernel.nix
@@ -1,12 +1,16 @@
 {
+  callPackage,
   autoreconfHook,
   pkg-config,
   stdenv,
-  pkgs,
   lib,
   kernel,
+  ethercat,
 }:
 let
+  common = callPackage ./common.nix { };
+
+  # From: https://docs.etherlab.org/ethercat/1.6/doxygen/devicedrivers.html
   deviceKernelCompatabilities = {
     "6.6" = [ "igc" ];
     "6.4" = [
@@ -125,75 +129,45 @@ let
     ];
   };
 
-  kernelVersionMajorMinor = builtins.concatStringsSep "." (
-    lib.lists.take 2 (builtins.splitVersion kernel.version)
-  );
+  kernelVersionMajorMinor =
+    with builtins;
+    concatStringsSep "." (lib.lists.take 2 (splitVersion kernel.version));
 
-  supportedDrivers = deviceKernelCompatabilities.${kernelVersionMajorMinor};
+  supportedDrivers = deviceKernelCompatabilities.${kernelVersionMajorMinor} or [ ];
 in
-stdenv.mkDerivation (
-  finalAttrs:
-  (
-    with pkgs.ethercat;
-    {
-      inherit version;
-      inherit src;
-      inherit meta;
-    }
-    // {
-      pname = "ethercat-kernel";
+common.overrideAttrs (
+  finalAttrs: previousAttrs: ({
+    pname = "${previousAttrs.pname}-kernel";
 
-      separateDebugInfo = true;
-      hardeningDisable = [
-        "pic"
-        "format"
-      ];
+    hardeningDisable = [
+      "pic"
+      "format"
+    ];
 
-      nativeBuildInputs = [
-        autoreconfHook
-        pkg-config
-        kernel.moduleBuildDependencies
-      ];
+    outputs = [
+      "bin"
+      "out"
+    ];
 
-      enableParallelBuilding = true;
+    buildInputs = [ kernel.moduleBuildDependencies ];
 
-      makeFlags = [
-        "KERNELRELEASE=${kernel.modDirVersion}"
-        "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-        "INSTALL_MOD_PATH=$(out)"
-      ];
+    makeFlags = [
+      "KERNELRELEASE=${kernel.modDirVersion}"
+      "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+      "INSTALL_MOD_PATH=$(bin)"
+    ];
 
-      configureFlags = [
-        # Components
+    configureFlags =
+      previousAttrs.configureFlags
+      ++ [
         "--enable-tool=no"
         "--enable-userlib=no"
         "--enable-kernel=yes"
-
-        # Features
-        "--enable-eoe=yes"
-        "--enable-cycles=yes"
-        "--enable-rtmutex=yes"
-        "--enable-hrtimer=yes"
-        "--enable-regalias=yes"
-        "--enable-refclkop=yes"
-        "--enable-tty=no" # Is broken
-        "--enable-wildcards"
-
-        # Devices
-        "--enable-generic"
-        "--enable-ccat"
-
-        # Kernel
         "--with-linux-dir=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+      ]
+      ++ builtins.map (driver: "--enable-${driver}=yes") supportedDrivers;
 
-        # Debugging
-        "--enable-debug-if=yes"
-        "--enable-debug-ring=no" # Is broken
-      ] ++ builtins.map (driver: "--enable-${driver}=yes") supportedDrivers;
-
-      buildFlags = [ "modules" ];
-
-      installTargets = [ "modules_install" ];
-    }
-  )
+    buildFlags = [ "modules" ];
+    installTargets = [ "modules_install" ];
+  })
 )
diff --git a/pkgs/by-name/et/ethercat/package.nix b/pkgs/by-name/et/ethercat/package.nix
index 2bca4a5a2374..af2027f71a89 100644
--- a/pkgs/by-name/et/ethercat/package.nix
+++ b/pkgs/by-name/et/ethercat/package.nix
@@ -1,112 +1,88 @@
 {
   autoreconfHook,
-  lib,
-  pkg-config,
-  stdenv,
-  fetchFromGitLab,
-  gitUpdater,
-  pkg-config,
-  systemdMinimal,
+  callPackage,
   doxygen,
   fig2dev,
-  python3,
-  inkscape,
+  git,
   graphviz,
+  inkscape,
+  lib,
+  python3,
+  systemdMinimal,
   texlive,
-  git,
 }:
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ethercat";
-  version = "1.6.2";
-
-  src = fetchFromGitLab {
-    owner = "etherlab.org";
-    repo = "ethercat";
-    rev = "refs/tags/${finalAttrs.version}";
-    hash = "sha256-NgRyvNvHy04jr7ieOscBYULRdWJ7YuHbuYbRrSfXYRU=";
-    fetchSubmodules = true;
-    leaveDotGit = true;
-  };
-
-  separateDebugInfo = true;
-  enableParallelBuilding = true;
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  buildInputs = [ systemdMinimal ];
-
-  outputs = [
-    "bin"
-    "dev"
-    "doc"
-  ];
-
-  configureFlags = [
-    # Components
-    "--enable-tool=yes"
-    "--enable-userlib=yes"
-    "--enable-kernel=no"
-
-    "--with-systemdsystemunitdir=$$out/lib/systemd/system"
-
-    # Features
-    "--enable-eoe=yes"
-    "--enable-cycles=yes"
-    "--enable-rtmutex=yes"
-    "--enable-hrtimer=yes"
-    "--enable-regalias=yes"
-    "--enable-refclkop=yes"
-    "--enable-tty=no" # Is broken in Kernel 6.6
-    "--enable-wildcards"
-
-    # Debugging
-    "--enable-debug-if=yes"
-    "--enable-debug-ring=yes"
-  ];
-
-  passthru.updateScript = gitUpdater { };
-
-  # See: https://gitlab.com/etherlab.org/ethercat/-/blob/6e8119b95563ba955954a68e5e2f4f3f861ac72e/.gitlab-ci.yml#L117
-  postPatch = ''
-    git show -s --format="\def\revision{%h}\def\gitversion{%(describe)}\def\gittag{%(describe:abbrev=0)}\def\gitauthor{%an}\def\isodate#1-#2-#3x{\day=#3 \month=#2 \year=#1}\isodate %csx" HEAD > documentation/git.tex
-  '';
-
-  postInstall = ''
-    mkdir -p $doc
-
-    echo "Build Doxygen docs"
-    make doc
-    cp -r doxygen-output/html $doc/html
-
-    echo "Build Doxygen LaTeX docs"
-    make -C doxygen-output/latex
-    cp -r doxygen-output/latex/refman.pdf $doc/ethercat_ref.pdf
-
-    echo "Build LateX manual"
-    mkdir -p documentation/external
-    make -C documentation
-    make -C documentation index
-    make -C documentation
-
-    cp documentation/*.pdf $doc
-  '';
-
-  postFixup = ''
-    mv $out/{share,lib,etc} $bin
-    find $out
-    echo
-    find $bin
-  '';
-
-  meta = with lib; {
-    description = "IgH EtherCAT Master for Linux";
-    homepage = "https://etherlab.org/ethercat";
-    changelog = "https://gitlab.com/etherlab.org/ethercat/-/blob/${finalAttrs.version}/NEWS";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ stv0g ];
-    platforms = platforms.linux;
+let
+  common = callPackage ./common.nix { };
+
+  tex = texlive.combine {
+    inherit (texlive)
+      collection-plaingeneric
+      collection-latexrecommended
+      collection-latexextra
+      collection-fontsrecommended
+      collection-fontutils
+      siunits
+      nomencl
+      babel
+      babel-french
+      ;
   };
-})
+in
+common.overrideAttrs (
+  finalAttrs: previousAttrs: {
+    buildInputs = [ systemdMinimal ];
+
+    nativeBuildInputs = previousAttrs.nativeBuildInputs ++ [
+      doxygen
+      fig2dev
+      python3
+      inkscape
+      graphviz
+      tex
+      git
+    ];
+
+    outputs = [
+      "bin"
+      "dev"
+      "doc"
+      "out"
+    ];
+
+    configureFlags = previousAttrs.configureFlags ++ [
+      "--enable-tool=yes"
+      "--enable-userlib=yes"
+      "--enable-kernel=no"
+      "--with-systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    ];
+
+    # See: https://gitlab.com/etherlab.org/ethercat/-/blob/6e8119b95563ba955954a68e5e2f4f3f861ac72e/.gitlab-ci.yml#L117
+    postPatch = ''
+      git show -s --format="\def\revision{%h}\def\gitversion{%(describe)}\def\gittag{%(describe:abbrev=0)}\def\gitauthor{%an}\def\isodate#1-#2-#3x{\day=#3 \month=#2 \year=#1}\isodate %csx" HEAD > documentation/git.tex
+    '';
+
+    postInstall = ''
+      mkdir -p $doc
+
+      echo "Build Doxygen docs"
+      make doc
+      cp -r doxygen-output/html $doc/html
+
+      echo "Build Doxygen LaTeX docs"
+      make -C doxygen-output/latex
+      cp -r doxygen-output/latex/refman.pdf $doc/ethercat_ref.pdf
+
+      echo "Build LateX manual"
+      mkdir -p documentation/external
+      make -C documentation
+      make -C documentation index
+      make -C documentation
+
+      cp documentation/*.pdf $doc
+    '';
+
+    postFixup = ''
+      mv $out/{share,lib,etc} $bin
+    '';
+  }
+)
