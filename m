From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.nifty8: don't override jaxlib
Date: Sun, 08 Dec 2024 09:34:08 +0000
Message-ID: <363130.patch.b070bad6cf88@nixpkgs.nixlore.dev>
In-Reply-To: <363130@nixpkgs.nixlore.dev>
References: <363130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363130/commits/b070bad6cf88646691f8683ff082bc002802226f
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nifty8/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/nifty8/default.nix b/pkgs/development/python-modules/nifty8/default.nix
index ba3e0f14932e..70e9140123db 100644
--- a/pkgs/development/python-modules/nifty8/default.nix
+++ b/pkgs/development/python-modules/nifty8/default.nix
@@ -1,12 +1,9 @@
 {
-  config,
   lib,
   stdenv,
   buildPythonPackage,
   fetchFromGitLab,
 
-  cudaSupport ? config.cudaSupport,
-
   # build-system
   setuptools,
 
@@ -48,7 +45,7 @@ buildPythonPackage rec {
     ducc0
     h5py
     jax
-    (jaxlib.override { inherit cudaSupport; })
+    jaxlib
     matplotlib
     mpi4py
     mpi
