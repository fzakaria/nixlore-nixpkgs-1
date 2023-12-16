From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] mpich: enable pmix support
Date: Sat, 16 Dec 2023 19:30:12 +0000
Message-ID: <274804.patch.5b4ad73974f0@nixpkgs.nixlore.dev>
In-Reply-To: <274804@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804/commits/5b4ad73974f05474065607f00652093aadaf802e
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Useful e.g. for using `srun` directly, assuming slurm built with pmix support
---
 pkgs/development/libraries/mpich/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 622ee233f9c4..c91e301add56 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -5,6 +5,8 @@
 , ch4backend
 # Process manager to build
 , withPm ? "hydra:gforker"
+, pmix
+, pmixSupport ? true
 } :
 
 assert (ch4backend.pname == "ucx" || ch4backend.pname == "libfabric");
@@ -27,6 +29,8 @@ stdenv.mkDerivation  rec {
   ] ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
     "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
     "FCFLAGS=-fallow-argument-mismatch"
+  ] ++ lib.optionals pmixSupport [
+    "--with-pmix=${lib.getDev pmix}"
   ];
 
   enableParallelBuilding = true;
