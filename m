From: "blenderfreaky" <blenderfreaky@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] adaptivecpp: remove nix version check (will always be >=24 now)
Date: Sun, 01 Dec 2024 22:22:51 +0000
Message-ID: <360893.patch.3407cc8f4a5c@nixpkgs.nixlore.dev>
In-Reply-To: <360893@nixpkgs.nixlore.dev>
References: <360893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360893/commits/3407cc8f4a5c0be812a89086064976c2f425c3fa
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/adaptivecpp/default.nix           | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/compilers/adaptivecpp/default.nix b/pkgs/development/compilers/adaptivecpp/default.nix
index 50129b3a07dc..6548cd5eedec 100644
--- a/pkgs/development/compilers/adaptivecpp/default.nix
+++ b/pkgs/development/compilers/adaptivecpp/default.nix
@@ -66,16 +66,13 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   # adaptivecpp makes use of clangs internal headers. Its cmake does not successfully discover them automatically on nixos, so we supply the path manually
-  cmakeFlags =
-    [
-      "-DCLANG_INCLUDE_PATH=${llvmPackages.libclang.dev}/include"
-      (lib.cmakeBool "WITH_CPU_BACKEND" ompSupport)
-      (lib.cmakeBool "WITH_CUDA_BACKEND" cudaSupport)
-      (lib.cmakeBool "WITH_ROCM_BACKEND" rocmSupport)
-    ]
-    ++ lib.optionals (lib.versionAtLeast finalAttrs.version "24") [
-      (lib.cmakeBool "WITH_OPENCL_BACKEND" openclSupport)
-    ];
+  cmakeFlags = [
+    "-DCLANG_INCLUDE_PATH=${llvmPackages.libclang.dev}/include"
+    (lib.cmakeBool "WITH_CPU_BACKEND" ompSupport)
+    (lib.cmakeBool "WITH_CUDA_BACKEND" cudaSupport)
+    (lib.cmakeBool "WITH_ROCM_BACKEND" rocmSupport)
+    (lib.cmakeBool "WITH_OPENCL_BACKEND" openclSupport)
+  ];
 
   # this hardening option breaks rocm builds
   hardeningDisable = [ "zerocallusedregs" ];
