From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.scs: don't use Accelerate on darwin
Date: Tue, 21 Nov 2023 20:43:47 +0000
Message-ID: <269040.patch.4970436e77d6@nixpkgs.nixlore.dev>
In-Reply-To: <269040@nixpkgs.nixlore.dev>
References: <269040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269040/commits/4970436e77d66f3f1e39435f2ce6a24b744b6253
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scs/default.nix            | 26 ++---------------
 .../development/python-modules/scs/meson.diff | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +--
 3 files changed, 32 insertions(+), 26 deletions(-)
 create mode 100644 pkgs/development/python-modules/scs/meson.diff

diff --git a/pkgs/development/python-modules/scs/default.nix b/pkgs/development/python-modules/scs/default.nix
index 5e95bed4cbdb..e0eb13938aec 100644
--- a/pkgs/development/python-modules/scs/default.nix
+++ b/pkgs/development/python-modules/scs/default.nix
@@ -5,7 +5,6 @@
 , fetchpatch
 , meson-python
 , pkg-config
-, Accelerate
 , blas
 , lapack
 , numpy
@@ -28,19 +27,8 @@ buildPythonPackage rec {
   };
 
   patches = [
-    # needed for building against netlib's reference blas implementation and
-    # the pkg-config patch. remove on next update
-    (fetchpatch {
-      name = "find-and-ld-lapack.patch";
-      url = "https://github.com/bodono/scs-python/commit/a0aea80e7d490770d6a47d2c79396f6c3341c1f9.patch";
-      hash = "sha256-yHF8f7SLoG7veZ6DEq1HVH6rT2KtFONwJtqSiKcxOdg=";
-    })
-    # add support for pkg-config. remove on next update
-    (fetchpatch {
-      name = "use-pkg-config.patch";
-      url = "https://github.com/bodono/scs-python/commit/dd17e2e5282ebe85f2df8a7c6b25cfdeb894970d.patch";
-      hash = "sha256-vSeSJeeu5Wx3RXPyB39YTo0RU8HtAojrUw85Q76/QzA=";
-    })
+    # don't use Accelerate on darwin
+    ./meson.diff
   ];
 
   nativeBuildInputs = [
@@ -48,9 +36,7 @@ buildPythonPackage rec {
     pkg-config
   ];
 
-  buildInputs = if stdenv.isDarwin then [
-    Accelerate
-  ] else [
+  buildInputs = [
     blas
     lapack
   ];
@@ -62,12 +48,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [ pytestCheckHook ];
   pythonImportsCheck = [ "scs" ];
-  disabledTests = lib.lists.optional (stdenv.system == "x86_64-linux") [
-    # `test/test_scs_rand.py` hang on "x86_64-linux" (https://github.com/NixOS/nixpkgs/pull/244532#pullrequestreview-1598095858)
-    "test_feasible"
-    "test_infeasibl"
-    "test_unbounded"
-  ];
 
   meta = with lib; {
     description = "Python interface for SCS: Splitting Conic Solver";
diff --git a/pkgs/development/python-modules/scs/meson.diff b/pkgs/development/python-modules/scs/meson.diff
new file mode 100644
index 000000000000..06377d580c6e
--- /dev/null
+++ b/pkgs/development/python-modules/scs/meson.diff
@@ -0,0 +1,28 @@
+diff --git a/meson.build b/meson.build
+index 3b29f06..c5d39ee 100644
+--- a/meson.build
++++ b/meson.build
+@@ -4,16 +4,16 @@ py = import('python').find_installation(pure: false)
+ 
+ cc = meson.get_compiler('c')
+ blas_deps = []
+-if host_machine.system() == 'darwin'
+-  blas_deps = [dependency('Accelerate')]
+-else
+-  blas_deps = [cc.find_library('openblas', static: get_option('link_blas_statically'), required : false)]
+-endif
++#if host_machine.system() == 'darwin'
++#  blas_deps = [dependency('Accelerate')]
++#else
++  blas_deps = [dependency('openblas', static: get_option('link_blas_statically'), required : false)]
++#endif
+ 
+ # try to find blas/cblas (e.g., Linux)
+ if not blas_deps[0].found()
+-    blas_deps = [cc.find_library('blas', static: get_option('link_blas_statically'), required : false)]
+-    cblas_dep = cc.find_library('cblas', static: get_option('link_blas_statically'), required : false)
++    blas_deps = [dependency('blas', static: get_option('link_blas_statically'), required : false)]
++    cblas_dep = dependency('cblas', static: get_option('link_blas_statically'), required : false)
+     if cblas_dep.found()
+         blas_deps += cblas_dep
+     endif
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4ce388234b5e..fc3776f3c84c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12691,9 +12691,7 @@ self: super: with self; {
 
   scikit-survival = callPackage ../development/python-modules/scikit-survival { };
 
-  scs = callPackage ../development/python-modules/scs {
-    inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate;
-  };
+  scs = callPackage ../development/python-modules/scs { };
 
   sdds = callPackage ../development/python-modules/sdds { };
 
