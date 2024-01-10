From: "Connor Baker" <connor.baker@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/34] cuda-modules/flags: use cudaAtLeast when possible
Date: Wed, 10 Jan 2024 02:36:57 +0000
Message-ID: <279952.patch.0304c9b726d1@nixpkgs.nixlore.dev>
In-Reply-To: <279952@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952/commits/0304c9b726d1dc1e12fa8c14f681a1f521d242fd
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/cuda-modules/flags.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/cuda-modules/flags.nix b/pkgs/development/cuda-modules/flags.nix
index 89ddfe53aea9..5f417287574d 100644
--- a/pkgs/development/cuda-modules/flags.nix
+++ b/pkgs/development/cuda-modules/flags.nix
@@ -7,6 +7,7 @@
   cudaCapabilities ? (config.cudaCapabilities or []),
   cudaForwardCompat ? (config.cudaForwardCompat or true),
   lib,
+  cudaAtLeast,
   cudaVersion,
   # gpus :: List Gpu
   gpus,
@@ -48,7 +49,7 @@ let
     gpu:
     let
       inherit (gpu) minCudaVersion maxCudaVersion;
-      lowerBoundSatisfied = strings.versionAtLeast cudaVersion minCudaVersion;
+      lowerBoundSatisfied = cudaAtLeast minCudaVersion;
       upperBoundSatisfied =
         (maxCudaVersion == null) || !(strings.versionOlder maxCudaVersion cudaVersion);
     in
@@ -286,7 +287,7 @@ assert let
   };
   actualWrapped = (builtins.tryEval (builtins.deepSeq actual actual)).value;
 in
-asserts.assertMsg ((strings.versionAtLeast cudaVersion "11.2") -> (expected == actualWrapped)) ''
+asserts.assertMsg ((cudaAtLeast "11.2") -> (expected == actualWrapped)) ''
   This test should only fail when using a version of CUDA older than 11.2, the first to support
   8.6.
   Expected: ${builtins.toJSON expected}
