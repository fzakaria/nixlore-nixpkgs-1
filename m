From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/18] cuda-modules: reenable functionality
Date: Sat, 20 Jan 2024 04:51:48 +0000
Message-ID: <282221.patch.f565379baf88@nixpkgs.nixlore.dev>
In-Reply-To: <282221@nixpkgs.nixlore.dev>
References: <282221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282221/commits/f565379baf885a9898b097364c745035c64d70da
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cuda-modules/backend-stdenv.nix           | 23 ++++++++++---------
 .../cuda-modules/cuda/overrides.nix           |  2 +-
 2 files changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/cuda-modules/backend-stdenv.nix b/pkgs/development/cuda-modules/backend-stdenv.nix
index 7374c45b58d4..7f2b9bad53e1 100644
--- a/pkgs/development/cuda-modules/backend-stdenv.nix
+++ b/pkgs/development/cuda-modules/backend-stdenv.nix
@@ -19,17 +19,18 @@ let
   assertCondition = true;
 in
 
-/*
+
 # We should use libstdc++ at least as new as nixpkgs' stdenv's one.
 assert let
-  cxxStdlibCuda = cudaStdenv.cc.cxxStdlib.package;
-  cxxStdlibNixpkgs = stdenv.cc.cxxStdlib.package;
+  cxxStdlibCuda = (cxxStdlib cudaStdenv).package;
+  cxxStdlibNixpkgs = (cxxStdlib stdenv).package;
 
   # Expose the C++ standard library we're using. See the comments on "General
   # libc++ support". This is also relevant when using older gcc than the
   # stdenv's, as may be required e.g. by CUDAToolkit's nvcc.
-  cxxStdlib = libcxx:
+  cxxStdlib = stdenv:
     let
+      libcxx = stdenv.cc.libcxx;
       givenLibcxx = libcxx != null && (libcxx.isLLVM or false);
       givenGccForLibs = libcxx != null && !(libcxx.isLLVM or false) && (libcxx.isGNU or false);
       libcxx_solib = "${lib.getLib libcxx}/lib";
@@ -39,14 +40,14 @@ assert let
       else if givenLibcxx then
         { kind = "libc++"; package = libcxx;  solib = libcxx_solib;}
       else
-        # We're probably using the `libstdc++` that came with our `gcc`.
-        # TODO: this is maybe not always correct?
-        # TODO: what happens when `nativeTools = true`?
-        { kind = "libstdc++"; package = cc; solib = cc_solib; }
-  ;
+        { kind = "libstdc++"; package = stdenv.cc;
+          solib = throw ''
+            # We're probably using the `libstdc++` that came with our `gcc`.
+            # TODO: this is maybe not always correct?
+            # TODO: what happens when `nativeTools = true`?
+          ''; };
 in
-((stdenv.cc.cxxStdlib.kind or null) == "libstdc++")
+(((cxxStdlib stdenv).kind or null) == "libstdc++")
 -> lib.versionAtLeast cxxStdlibCuda.version cxxStdlibNixpkgs.version;
-*/
 
 lib.extendDerivation assertCondition passthruExtra cudaStdenv
diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
index 69ddab17bac3..bf631170ad8d 100644
--- a/pkgs/development/cuda-modules/cuda/overrides.nix
+++ b/pkgs/development/cuda-modules/cuda/overrides.nix
@@ -112,7 +112,7 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
         useCcForLibs = true;
         gccForLibs = ccForLibs-wrapper.cc;
       };
-      cxxStdlibDir = ccForLibs-wrapper.cxxStdlib.solib or (throw "necessary to fix CI");
+      cxxStdlibDir = "${lib.getLib ccForLibs-wrapper.libcxx}/lib";
     in
     {
 
