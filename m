From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] cudaPackages.backendStdenv: use gccForLibs
Date: Fri, 22 Dec 2023 02:48:05 +0000
Message-ID: <275947.patch.210ce3840807@nixpkgs.nixlore.dev>
In-Reply-To: <275947@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947/commits/210ce3840807a87b7e407fed6ce8ec04e6e318bc
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

instead of the unreliable libcxx hack

(cherry picked from commit dc6a8f9f7912363577e11520bafa040c0db14359)
---
 .../cuda-modules/backend-stdenv.nix           | 29 +++++++++++++------
 .../python-modules/jaxlib/default.nix         |  1 -
 2 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/cuda-modules/backend-stdenv.nix b/pkgs/development/cuda-modules/backend-stdenv.nix
index 10fedd1e6f27..f57babdc9b57 100644
--- a/pkgs/development/cuda-modules/backend-stdenv.nix
+++ b/pkgs/development/cuda-modules/backend-stdenv.nix
@@ -7,6 +7,7 @@
   stdenv,
   wrapCCWith,
 }:
+
 let
   gccMajorVersion = nvccCompatibilities.${cudaVersion}.gccMaxMajorVersion;
   # We use buildPackages (= pkgsBuildHost) because we look for a gcc that
@@ -15,25 +16,35 @@ let
   # The target platform of buildPackages.gcc is our host platform, so its
   # .lib output should be the libstdc++ we want to be writing in the runpaths
   # Cf. https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164564576
-  nixpkgsCompatibleLibstdcxx = buildPackages.gcc.cc.lib;
+  ccForLibs = stdenv.cc.cc;
+  cxxStdlib = lib.getLib ccForLibs;
   nvccCompatibleCC = buildPackages."gcc${gccMajorVersion}".cc;
 
   cc = wrapCCWith {
     cc = nvccCompatibleCC;
 
-    # This option is for clang's libcxx, but we (ab)use it for gcc's libstdc++.
-    # Note that libstdc++ maintains forward-compatibility: if we load a newer
-    # libstdc++ into the process, we can still use libraries built against an
-    # older libstdc++. This, in practice, means that we should use libstdc++ from
-    # the same stdenv that the rest of nixpkgs uses.
-    # We currently do not try to support anything other than gcc and linux.
-    libcxx = nixpkgsCompatibleLibstdcxx;
+    # Note: normally the `useCcForLibs`/`gccForLibs` mechanism is used to get a
+    # clang based `cc` to use `libstdc++` (from gcc).
+
+    # Here we (ab)use it to use a `libstdc++` from a different `gcc` than our
+    # `cc`.
+
+    # Note that this does not inhibit our `cc`'s lib dir from being added to
+    # cflags/ldflags (see `cc_solib` in `cc-wrapper`) but this is okay: our
+    # `gccForLibs`'s paths should take precedence.
+    useCcForLibs = true;
+    gccForLibs = ccForLibs;
   };
   cudaStdenv = overrideCC stdenv cc;
   passthruExtra = {
-    inherit nixpkgsCompatibleLibstdcxx;
+    nixpkgsCompatibleLibstdcxx = lib.warn "cudaPackages.backendStdenv.nixpkgsCompatibleLibstdcxx is misnamed, deprecated, and will be removed after 24.05" cxxStdlib;
     # cc already exposed
   };
   assertCondition = true;
 in
+
+# We should use libstdc++ at least as new as nixpkgs' stdenv's one.
+assert ((stdenv.cc.cxxStdlib.kind or null) == "libstdc++")
+  -> lib.versionAtLeast cxxStdlib.version stdenv.cc.cxxStdlib.lib.version;
+
 lib.extendDerivation assertCondition passthruExtra cudaStdenv
diff --git a/pkgs/development/python-modules/jaxlib/default.nix b/pkgs/development/python-modules/jaxlib/default.nix
index d8dc4d67a594..aadb9673dc6a 100644
--- a/pkgs/development/python-modules/jaxlib/default.nix
+++ b/pkgs/development/python-modules/jaxlib/default.nix
@@ -282,7 +282,6 @@ let
       #    loading multiple extensions in the same python program due to duplicate protobuf DBs.
       # 2) Patch python path in the compiler driver.
       preBuild = lib.optionalString cudaSupport ''
-        export NIX_LDFLAGS+=" -L${backendStdenv.nixpkgsCompatibleLibstdcxx}/lib"
         patchShebangs ../output/external/xla/third_party/gpus/crosstool/clang/bin/crosstool_wrapper_driver_is_not_gcc.tpl
       '' + lib.optionalString stdenv.isDarwin ''
         # Framework search paths aren't added by bintools hook
