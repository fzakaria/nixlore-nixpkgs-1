From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] adaptivecpp: remove wrapper
Date: Sun, 01 Dec 2024 22:22:50 +0000
Message-ID: <360893.patch.3e2b7635001f@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/3e2b7635001f1f21bd7c85cacefe7a5c507f730f
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/adaptivecpp/default.nix            | 16 ----------------
 pkgs/development/compilers/adaptivecpp/tests.nix |  8 +++++---
 2 files changed, 5 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/compilers/adaptivecpp/default.nix b/pkgs/development/compilers/adaptivecpp/default.nix
index e6c6b433b644..50129b3a07dc 100644
--- a/pkgs/development/compilers/adaptivecpp/default.nix
+++ b/pkgs/development/compilers/adaptivecpp/default.nix
@@ -80,22 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
   # this hardening option breaks rocm builds
   hardeningDisable = [ "zerocallusedregs" ];
 
-  postFixup =
-    ''
-      wrapProgram $out/bin/syclcc-clang \
-        --prefix PATH : ${
-          lib.makeBinPath [
-            python3
-            lld
-          ]
-        } \
-        --add-flags "-L${llvmPackages.openmp}/lib" \
-        --add-flags "-I${llvmPackages.openmp.dev}/include" \
-    ''
-    + lib.optionalString rocmSupport ''
-      --add-flags "--rocm-device-lib-path=${rocmPackages.rocm-device-libs}/amdgcn/bitcode"
-    '';
-
   passthru = {
     # For tests
     inherit (finalAttrs) nativeBuildInputs buildInputs;
diff --git a/pkgs/development/compilers/adaptivecpp/tests.nix b/pkgs/development/compilers/adaptivecpp/tests.nix
index f91af4c08929..25e656cb2fb2 100644
--- a/pkgs/development/compilers/adaptivecpp/tests.nix
+++ b/pkgs/development/compilers/adaptivecpp/tests.nix
@@ -2,9 +2,11 @@
   lib,
   stdenv,
   adaptivecpp,
-  # after cursory testing it seems like this isn't really useful, but if errors pop up, maybe look into restricting the targets
-  targetsBuild ? null,
-  targetsRun ? null,
+  # within the nix sandbox, the tests will likely be unable to access the gpu.
+  # for now we just test omp by default as a sanity check,
+  # however the bulk of work in acpp focuses on the generic target, so we want to switch to that.
+  targetsBuild ? "omp",
+  targetsRun ? "omp",
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "${adaptivecpp.pname}-tests";
