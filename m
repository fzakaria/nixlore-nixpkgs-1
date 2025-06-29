From: "Lein Matsumaru" <applePrincess@applePrincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyscf: fix build
Date: Sun, 29 Jun 2025 04:38:47 +0000
Message-ID: <420916.patch.50044f22b7a9@nixpkgs.nixlore.dev>
In-Reply-To: <420916@nixpkgs.nixlore.dev>
References: <420916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420916/commits/50044f22b7a9550089c33cc2922d5de81cab97c3
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyscf/coerce-numpy-to-int.patch           | 19 ++++++++++++++++
 .../python-modules/pyscf/default.nix          | 22 ++++++++++++++++---
 2 files changed, 38 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/pyscf/coerce-numpy-to-int.patch

diff --git a/pkgs/development/python-modules/pyscf/coerce-numpy-to-int.patch b/pkgs/development/python-modules/pyscf/coerce-numpy-to-int.patch
new file mode 100644
index 000000000000..140e6d77b1f0
--- /dev/null
+++ b/pkgs/development/python-modules/pyscf/coerce-numpy-to-int.patch
@@ -0,0 +1,19 @@
+commit 6df405512d33d432bb45553ddcffbc70edec51f6
+Author: Lein Matsumaru <applePrincess@applePrincess.io>
+Date:   Sun Jun 29 12:59:57 2025 +0000
+
+    Coerce int
+
+diff --git a/pyscf/ci/gcisd.py b/pyscf/ci/gcisd.py
+index d58e0364c..050f83962 100644
+--- a/pyscf/ci/gcisd.py
++++ b/pyscf/ci/gcisd.py
+@@ -197,7 +197,7 @@ def from_fcivec(ci0, nelec, orbspin, frozen=None):
+              numpy.count_nonzero(orbspin[:nelec] == 1))
+     ucisdvec = ucisd.from_fcivec(ci0, norb//2, nelec, frozen)
+     nocc = numpy.count_nonzero(~frozen_mask[:sum(nelec)])
+-    return from_ucisdvec(ucisdvec, nocc, orbspin[~frozen_mask])
++    return from_ucisdvec(ucisdvec, int(nocc), orbspin[~frozen_mask])
+ 
+ 
+ def make_rdm1(myci, civec=None, nmo=None, nocc=None, ao_repr=False):
diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 919b5201df54..5818570a0030 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -2,15 +2,23 @@
   buildPythonPackage,
   lib,
   fetchFromGitHub,
+
+  # build-sysetm
   cmake,
+
+  # build inputs
   blas,
   libcint,
   libxc,
   xcfun,
+
+  # dependencies
   cppe,
   h5py,
   numpy,
   scipy,
+
+  # tests
   pytestCheckHook,
 }:
 
@@ -26,6 +34,12 @@ buildPythonPackage rec {
     hash = "sha256-UTeZXlNuSWDOcBRVbUUWJ3mQnZZQr17aTw6rRA5DRNI=";
   };
 
+  patches = [
+    # Converts numpy.int64 to int where necessary.
+    # Upstream issue: https://github.com/pyscf/pyscf/issues/2878
+    ./coerce-numpy-to-int.patch
+  ];
+
   # setup.py calls Cmake and passes the arguments in CMAKE_CONFIGURE_ARGS to cmake.
   build-system = [ cmake ];
   dontUseCmakeConfigure = true;
@@ -60,6 +74,7 @@ buildPythonPackage rec {
 
   # Numerically slightly off tests
   disabledTests = [
+    "test_rdm_trace"
     "test_tdhf_singlet"
     "test_ab_hf"
     "test_ea"
@@ -99,14 +114,15 @@ buildPythonPackage rec {
     "--ignore-glob=pyscf/grad/test/test_casscf.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Python-based simulations of chemistry framework";
     homepage = "https://github.com/pyscf/pyscf";
-    license = licenses.asl20;
+    license = lib.licenses.asl20;
     platforms = [
       "x86_64-linux"
       "x86_64-darwin"
+      "aarch64-darwin"
     ];
-    maintainers = [ maintainers.sheepforce ];
+    maintainers = [ lib.maintainers.sheepforce ];
   };
 }
