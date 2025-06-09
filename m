From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] p4est-sc: 0-unstable-2021-06-14 -> 2.8.7
Date: Mon, 09 Jun 2025 22:54:59 +0000
Message-ID: <415439.patch.ec52fb35db93@nixpkgs.nixlore.dev>
In-Reply-To: <415439@nixpkgs.nixlore.dev>
References: <415439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415439/commits/ec52fb35db93a413508c472f23fb1cbb312c21b9
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p4/p4est-sc/package.nix          | 78 +++++++++++++++++++
 .../science/math/p4est-sc/default.nix         | 78 -------------------
 pkgs/top-level/all-packages.nix               |  6 +-
 3 files changed, 79 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/p4/p4est-sc/package.nix
 delete mode 100644 pkgs/development/libraries/science/math/p4est-sc/default.nix

diff --git a/pkgs/by-name/p4/p4est-sc/package.nix b/pkgs/by-name/p4/p4est-sc/package.nix
new file mode 100644
index 000000000000..1cf4510c4071
--- /dev/null
+++ b/pkgs/by-name/p4/p4est-sc/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  mpi,
+  zlib,
+  jansson,
+  mpiCheckPhaseHook,
+  debug ? false,
+  mpiSupport ? true,
+
+  # passthru.tests
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "p4est-sc";
+  version = "2.8.7";
+
+  src = fetchFromGitHub {
+    owner = "cburstedde";
+    repo = "libsc";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-oeEYNaYx1IdEWefctgUZVUa6wnb8K3z5Il2Y9MtQwBc=";
+  };
+
+  strictDeps = true;
+
+  postPatch = ''
+    echo $version > .tarball-version
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ] ++ lib.optional mpiSupport mpi;
+
+  propagatedBuildInputs = [
+    zlib
+    jansson
+  ];
+
+  configureFlags =
+    [
+      "LDFLAGS=-lm"
+    ]
+    ++ lib.optionals mpiSupport [
+      "--enable-mpi"
+      "CC=mpicc"
+    ]
+    ++ lib.optional debug "--enable-debug";
+
+  __darwinAllowLocalNetworking = mpiSupport;
+
+  nativeCheckInputs = lib.optionals mpiSupport [
+    mpiCheckPhaseHook
+  ];
+
+  doCheck = true;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Support for parallel scientific applications";
+    longDescription = ''
+      The SC library provides support for parallel scientific applications.
+      Its main purpose is to support the p4est software library, hence
+      this package is called p4est-sc, but it works standalone, too.
+    '';
+    homepage = "https://www.p4est.org/";
+    downloadPage = "https://github.com/cburstedde/libsc.git";
+    pkgConfigModules = [ "libsc" ];
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
diff --git a/pkgs/development/libraries/science/math/p4est-sc/default.nix b/pkgs/development/libraries/science/math/p4est-sc/default.nix
deleted file mode 100644
index 559742f678e2..000000000000
--- a/pkgs/development/libraries/science/math/p4est-sc/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  mpiCheckPhaseHook,
-  autoreconfHook,
-  pkg-config,
-  p4est-sc-debugEnable ? true,
-  p4est-sc-mpiSupport ? true,
-  mpi,
-  zlib,
-}:
-
-let
-  dbg = lib.optionalString debugEnable "-dbg";
-  debugEnable = p4est-sc-debugEnable;
-  mpiSupport = p4est-sc-mpiSupport;
-in
-stdenv.mkDerivation {
-  pname = "p4est-sc${dbg}";
-  version = "unstable-2021-06-14";
-
-  # fetch an untagged snapshot of the prev3-develop branch
-  src = fetchFromGitHub {
-    owner = "cburstedde";
-    repo = "libsc";
-    rev = "1ae814e3fb1cc5456652e0d77550386842cb9bfb";
-    sha256 = "14vm0b162jh8399pgpsikbwq4z5lkrw9vfzy3drqykw09n6nc53z";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  propagatedNativeBuildInputs = lib.optional mpiSupport mpi;
-  propagatedBuildInputs = [ zlib ];
-  inherit debugEnable mpiSupport;
-
-  postPatch = ''
-    echo "dist_scaclocal_DATA += config/sc_v4l2.m4" >> Makefile.am
-  '';
-  preConfigure = ''
-    echo "2.8.0" > .tarball-version
-    ${lib.optionalString mpiSupport "unset CC"}
-  '';
-
-  configureFlags =
-    [ "--enable-pthread=-pthread" ]
-    ++ lib.optional debugEnable "--enable-debug"
-    ++ lib.optional mpiSupport "--enable-mpi";
-
-  dontDisableStatic = true;
-  enableParallelBuilding = true;
-  makeFlags = [ "V=0" ];
-
-  nativeCheckInputs = lib.optionals mpiSupport [
-    mpiCheckPhaseHook
-  ];
-
-  # disallow Darwin checks due to prototype incompatibility of qsort_r
-  # to be fixed in a future version of the source code
-  doCheck = !stdenv.hostPlatform.isDarwin && stdenv.hostPlatform == stdenv.buildPlatform;
-
-  meta = {
-    branch = "prev3-develop";
-    description = "Support for parallel scientific applications";
-    longDescription = ''
-      The SC library provides support for parallel scientific applications.
-      Its main purpose is to support the p4est software library, hence
-      this package is called p4est-sc, but it works standalone, too.
-    '';
-    homepage = "https://www.p4est.org/";
-    downloadPage = "https://github.com/cburstedde/libsc.git";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1106bcc38e36..1607e8dae266 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15397,11 +15397,7 @@ with pkgs;
     nodejs = nodejs_20;
   };
 
-  p4est-sc = callPackage ../development/libraries/science/math/p4est-sc {
-    p4est-sc-debugEnable = false;
-  };
-
-  p4est-sc-dbg = callPackage ../development/libraries/science/math/p4est-sc { };
+  p4est-sc-dbg = p4est-sc.override { debug = true; };
 
   p4est = callPackage ../development/libraries/science/math/p4est { };
 
