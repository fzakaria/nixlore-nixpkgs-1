From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/17] adaptivecpp: add tests
Date: Sun, 01 Dec 2024 22:22:47 +0000
Message-ID: <360893.patch.caf649c0025f@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/caf649c0025f915b9adec7a393e1e698b3e35695
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/adaptivecpp/default.nix         | 10 ++++++
 .../compilers/adaptivecpp/tests.nix           | 34 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/development/compilers/adaptivecpp/tests.nix

diff --git a/pkgs/development/compilers/adaptivecpp/default.nix b/pkgs/development/compilers/adaptivecpp/default.nix
index 971a42ab4366..fc8392af3f9b 100644
--- a/pkgs/development/compilers/adaptivecpp/default.nix
+++ b/pkgs/development/compilers/adaptivecpp/default.nix
@@ -17,6 +17,7 @@
   rocmSupport ? config.rocmSupport,
   cudaSupport ? config.cudaSupport,
   autoAddDriverRunpath,
+  callPackage,
 }:
 let
   inherit (llvmPackages) stdenv;
@@ -94,6 +95,15 @@ stdenv.mkDerivation (finalAttrs: {
       --add-flags "--rocm-device-lib-path=${rocmPackages.rocm-device-libs}/amdgcn/bitcode"
     '';
 
+  passthru = {
+    # For tests
+    inherit (finalAttrs) nativeBuildInputs buildInputs;
+
+    tests = {
+      sycl = callPackage ./tests.nix { };
+    };
+  };
+
   meta = with lib; {
     homepage = "https://github.com/AdaptiveCpp/AdaptiveCpp";
     description = "Multi-backend implementation of SYCL for CPUs and GPUs";
diff --git a/pkgs/development/compilers/adaptivecpp/tests.nix b/pkgs/development/compilers/adaptivecpp/tests.nix
new file mode 100644
index 000000000000..0bae890bbde1
--- /dev/null
+++ b/pkgs/development/compilers/adaptivecpp/tests.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  adaptivecpp,
+  # after cursory testing it seems like this isn't really useful, but if errors pop up, maybe look into restricting the targets
+  #targets ? "",
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "${adaptivecpp.pname}-tests";
+  inherit (adaptivecpp)
+    version
+    src
+    nativeBuildInputs
+    buildInputs
+    ;
+
+  sourceRoot = "${adaptivecpp.src.name}/tests";
+
+  cmakeFlags = [
+    # see above
+    #"-DACCP_TARGETS=\"${targets}\""
+    "-DAdaptiveCpp_DIR=${adaptivecpp}/lib/cmake/AdaptiveCpp"
+  ];
+
+  doCheck = true;
+  checkPhase = ''
+    # the test runner wants to write to $HOME/.acpp, so we need to have it point to a real directory
+    mkdir home
+    export HOME=`pwd`/home
+
+    ./sycl_tests
+  '';
+
+  installPhase = "touch $out";
+})
