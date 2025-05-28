From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dlib: 19.24.9 -> 20.0
Date: Wed, 28 May 2025 23:13:47 +0000
Message-ID: <411915.patch.a65c26704776@nixpkgs.nixlore.dev>
In-Reply-To: <411915@nixpkgs.nixlore.dev>
References: <411915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411915/commits/a65c267047765b5ced6bd8b5dac29ac162fc16f1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dl/dlib/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dl/dlib/package.nix b/pkgs/by-name/dl/dlib/package.nix
index 09135b652d75..4b0e21b208da 100644
--- a/pkgs/by-name/dl/dlib/package.nix
+++ b/pkgs/by-name/dl/dlib/package.nix
@@ -20,13 +20,13 @@
 }@inputs:
 (if cudaSupport then cudaPackages.backendStdenv else inputs.stdenv).mkDerivation rec {
   pname = "dlib";
-  version = "19.24.9";
+  version = "20.0";
 
   src = fetchFromGitHub {
     owner = "davisking";
     repo = "dlib";
     tag = "v${version}";
-    sha256 = "sha256-Uil7Eh6LNaglrMY6fK6b00PdA4E2KnZKng4s7v1tewo=";
+    sha256 = "sha256-VTX7s0p2AzlvPUsSMXwZiij+UY9g2y+a1YIge9bi0sw=";
   };
 
   postPatch = ''
@@ -40,6 +40,9 @@
       (lib.cmakeBool "USE_AVX_INSTRUCTIONS" avxSupport)
       (lib.cmakeBool "DLIB_USE_CUDA" cudaSupport)
     ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
+      (lib.cmakeBool "USE_NEON_INSTRUCTIONS" false)
+    ]
     ++ lib.optionals cudaSupport [
       (lib.cmakeFeature "DLIB_USE_CUDA_COMPUTE_CAPABILITIES" (
         builtins.concatStringsSep "," (with cudaPackages.flags; map dropDots cudaCapabilities)
