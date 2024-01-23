From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] openmpi: force --with-uc{c,x}
Date: Tue, 23 Jan 2024 03:09:28 +0000
Message-ID: <283071.patch.1dbe55c93fe9@nixpkgs.nixlore.dev>
In-Reply-To: <283071@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071/commits/1dbe55c93fe903eeefc756063ba3965ca7892cff
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

...which were previously ignored; these already support CUDA since a while ago

(cherry picked from commit 559608567aea79d450be226e7057491f9725d303)
---
 pkgs/development/libraries/openmpi/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 1d0136b741f1..4c567df3adbd 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -46,7 +46,15 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib ]
     ++ lib.optionals (withPmi == "slurm") [ (lib.getLib slurm) ]
-    ++ lib.optionals stdenv.isLinux [ libnl numactl pmix ucx ucc ]
+    ++ lib.optionals stdenv.isLinux [
+      libnl
+      numactl
+      pmix
+      (lib.getDev ucc)
+      (lib.getLib ucc)
+      (lib.getDev ucx)
+      (lib.getLib ucx)
+    ]
     ++ lib.optionals cudaSupport [ cudaPackages.cuda_cudart ]
     ++ [ libevent hwloc ]
     ++ lib.optional (stdenv.isLinux || stdenv.isFreeBSD) rdma-core
@@ -64,7 +72,6 @@ stdenv.mkDerivation rec {
       (lib.withFeature true "ucc")
       (lib.withFeature true "ucx")
 
-      (lib.enableFeature (!cudaSupport) "mca-dso")
       (lib.withFeatureAs cudaSupport "cuda" (lib.getDev cudaPackages.cuda_cudart))
       (lib.withFeatureAs cudaSupport "cuda-libdir" (lib.getLib cudaPackages.cuda_cudart))
       (lib.enableFeature cudaSupport "dlopen")
