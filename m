From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages_6.rocm-runtime: fix shebangs correctly for strictDeps
Date: Fri, 18 Apr 2025 12:35:06 +0000
Message-ID: <399730.patch.dab3970f5382@nixpkgs.nixlore.dev>
In-Reply-To: <399730@nixpkgs.nixlore.dev>
References: <399730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399730/commits/dab3970f538225c5b742f8468e17b372cb19f460
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/rocm-modules/6/rocm-runtime/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index 4c67224e1808..626afc4ac775 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     elfutils
     libdrm
     numactl
+    # without valgrind, additional work for "kCodeCopyAligned11" is done in the installPhase
     valgrind
     libxml2
   ];
@@ -85,6 +86,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
+    patchShebangs --build \
+      runtime/hsa-runtime/core/runtime/trap_handler/create_trap_handler_header.sh \
+      runtime/hsa-runtime/core/runtime/blit_shaders/create_blit_shader_header.sh \
+      runtime/hsa-runtime/image/blit_src/create_hsaco_ascii_file.sh
     patchShebangs --host image core runtime
 
     substituteInPlace CMakeLists.txt \
