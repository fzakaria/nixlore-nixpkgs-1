From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] p4est: 0-unstable-2021-06-22 -> 2.8.7
Date: Mon, 09 Jun 2025 22:55:00 +0000
Message-ID: <415439.patch.556cd7c66d2b@nixpkgs.nixlore.dev>
In-Reply-To: <415439@nixpkgs.nixlore.dev>
References: <415439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415439/commits/556cd7c66d2bd38c07416996e31734b9e2a79102
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/p4/p4est/package.nix             | 88 +++++++++++++++++++
 .../libraries/science/math/p4est/default.nix  | 77 ----------------
 .../science/math/p4est/p4est-metis.patch      | 26 ------
 pkgs/top-level/all-packages.nix               |  6 +-
 4 files changed, 89 insertions(+), 108 deletions(-)
 create mode 100644 pkgs/by-name/p4/p4est/package.nix
 delete mode 100644 pkgs/development/libraries/science/math/p4est/default.nix
 delete mode 100644 pkgs/development/libraries/science/math/p4est/p4est-metis.patch

diff --git a/pkgs/by-name/p4/p4est/package.nix b/pkgs/by-name/p4/p4est/package.nix
new file mode 100644
index 000000000000..996422b56194
--- /dev/null
+++ b/pkgs/by-name/p4/p4est/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  metis,
+  p4est-sc,
+  mpi,
+  mpiCheckPhaseHook,
+  debug ? false,
+  withMetis ? true,
+  mpiSupport ? true,
+
+  # passthru.tests
+  testers,
+}:
+let
+  p4est-sc' = p4est-sc.override { inherit mpi mpiSupport debug; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "p4est";
+  version = "2.8.7";
+
+  src = fetchFromGitHub {
+    owner = "cburstedde";
+    repo = "p4est";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-8JvKaYOP4IO1Xmim74KNHvMLOV3y9VRoT76RBCaRyhI=";
+  };
+
+  strictDeps = true;
+
+  postPatch = ''
+    echo $version > .tarball-version
+
+    substituteInPlace Makefile.am \
+      --replace-fail "@P4EST_SC_AMFLAGS@" "-I ${p4est-sc}/share/aclocal"
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ] ++ lib.optional mpiSupport mpi;
+
+  buildInputs = [
+    metis
+  ];
+
+  propagatedBuildInputs = [ p4est-sc' ];
+
+  configureFlags =
+    [
+      "--with-sc=${p4est-sc'}"
+      "--with-metis"
+      "--enable-p6est"
+      "LDFLAGS=-lm"
+    ]
+    ++ lib.optionals mpiSupport [
+      "--enable-mpi"
+      "CC=mpicc"
+    ]
+    ++ lib.optional debug "--enable-debug";
+
+  doCheck = true;
+
+  __darwinAllowLocalNetworking = mpiSupport;
+
+  nativeCheckInputs = lib.optionals mpiSupport [
+    mpiCheckPhaseHook
+  ];
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  meta = {
+    description = "Parallel AMR on Forests of Octrees";
+    longDescription = ''
+      The p4est software library provides algorithms for parallel AMR.
+      AMR refers to Adaptive Mesh Refinement, a technique in scientific
+      computing to cover the domain of a simulation with an adaptive mesh.
+    '';
+    homepage = "https://www.p4est.org/";
+    downloadPage = "https://github.com/cburstedde/p4est.git";
+    pkgConfigModules = [ "p4est" ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
diff --git a/pkgs/development/libraries/science/math/p4est/default.nix b/pkgs/development/libraries/science/math/p4est/default.nix
deleted file mode 100644
index 31613dd64259..000000000000
--- a/pkgs/development/libraries/science/math/p4est/default.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  p4est-withMetis ? true,
-  metis,
-  p4est-sc,
-  mpiCheckPhaseHook,
-}:
-
-let
-  inherit (p4est-sc) debugEnable mpiSupport;
-  dbg = lib.optionalString debugEnable "-dbg";
-  withMetis = p4est-withMetis;
-in
-stdenv.mkDerivation {
-  pname = "p4est${dbg}";
-  version = "unstable-2021-06-22";
-
-  # fetch an untagged snapshot of the prev3-develop branch
-  src = fetchFromGitHub {
-    owner = "cburstedde";
-    repo = "p4est";
-    rev = "7423ac5f2b2b64490a7a92e5ddcbd251053c4dee";
-    sha256 = "0vffnf48rzw6d0as4c3x1f31b4kapmdzr1hfj5rz5ngah72gqrph";
-  };
-
-  strictDeps = true;
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-  propagatedBuildInputs = [ p4est-sc ];
-  buildInputs = lib.optional withMetis metis;
-  inherit debugEnable mpiSupport withMetis;
-
-  patches = [ ./p4est-metis.patch ];
-  postPatch = ''
-    sed -i -e "s:\(^\s*ACLOCAL_AMFLAGS.*\)\s@P4EST_SC_AMFLAGS@\s*$:\1 -I ${p4est-sc}/share/aclocal:" Makefile.am
-  '';
-  preAutoreconf = ''
-    echo "2.8.0" > .tarball-version
-  '';
-  preConfigure = lib.optionalString mpiSupport ''
-    unset CC
-  '';
-
-  configureFlags =
-    p4est-sc.configureFlags ++ [ "--with-sc=${p4est-sc}" ] ++ lib.optional withMetis "--with-metis";
-
-  inherit (p4est-sc)
-    makeFlags
-    dontDisableStatic
-    enableParallelBuilding
-    doCheck
-    ;
-
-  nativeCheckInputs = lib.optionals mpiSupport [
-    mpiCheckPhaseHook
-  ];
-
-  meta = {
-    branch = "prev3-develop";
-    description = "Parallel AMR on Forests of Octrees";
-    longDescription = ''
-      The p4est software library provides algorithms for parallel AMR.
-      AMR refers to Adaptive Mesh Refinement, a technique in scientific
-      computing to cover the domain of a simulation with an adaptive mesh.
-    '';
-    homepage = "https://www.p4est.org/";
-    downloadPage = "https://github.com/cburstedde/p4est.git";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/development/libraries/science/math/p4est/p4est-metis.patch b/pkgs/development/libraries/science/math/p4est/p4est-metis.patch
deleted file mode 100644
index 46b8dc8af08c..000000000000
--- a/pkgs/development/libraries/science/math/p4est/p4est-metis.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/p4est_connectivity.c b/src/p4est_connectivity.c
-index 95339136..c93528f2 100644
---- a/src/p4est_connectivity.c
-+++ b/src/p4est_connectivity.c
-@@ -3715,6 +3715,7 @@ p4est_connectivity_reorder_newid (sc_MPI_Comm comm, int k,
-                                   sc_array_t * newid)
- {
-   const int           n = (int) conn->num_trees;
-+  int                 metis_n;
-   int                *xadj;
-   int                *adjncy;
-   int                *part;
-@@ -3862,10 +3863,12 @@ p4est_connectivity_reorder_newid (sc_MPI_Comm comm, int k,
- 
-     P4EST_GLOBAL_INFO ("Entering metis\n");
-     /* now call metis */
-+    metis_n = n;
-     P4EST_EXECUTE_ASSERT_INT
--      (METIS_PartGraphRecursive (&n, &ncon, xadj, adjncy, NULL, NULL,
-+      (METIS_PartGraphRecursive (&metis_n, &ncon, xadj, adjncy, NULL, NULL,
-                                  NULL, &k, NULL, NULL, NULL, &volume, part),
-        METIS_OK);
-+    P4EST_ASSERT (metis_n == n);
-     P4EST_GLOBAL_INFO ("Done metis\n");
- 
-     P4EST_GLOBAL_STATISTICSF ("metis volume %d\n", volume);
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1607e8dae266..0eb7afae7ba4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15399,11 +15399,7 @@ with pkgs;
 
   p4est-sc-dbg = p4est-sc.override { debug = true; };
 
-  p4est = callPackage ../development/libraries/science/math/p4est { };
-
-  p4est-dbg = callPackage ../development/libraries/science/math/p4est {
-    p4est-sc = p4est-sc-dbg;
-  };
+  p4est-dbg = p4est.override { debug = true; };
 
   sageWithDoc = sage.override { withDoc = true; };
 
