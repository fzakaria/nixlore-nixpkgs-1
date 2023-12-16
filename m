From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mpich: extend the warning about pmix
Date: Sat, 16 Dec 2023 19:30:15 +0000
Message-ID: <274804.patch.947614897ecf@nixpkgs.nixlore.dev>
In-Reply-To: <274804@nixpkgs.nixlore.dev>
References: <274804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274804/commits/947614897ecf2d726f76c3fc5933ab64bbdb5419
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpich/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 0108867dc771..8f3d1f92be7f 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -3,10 +3,12 @@
 # either libfabric or ucx work for ch4backend on linux. On darwin, neither of
 # these libraries currently build so this argument is ignored on Darwin.
 , ch4backend
-# Process manager to build,
+# Process managers to build (`--with-pm`),
 # cf. https://github.com/pmodels/mpich/blob/b80a6d7c24defe7cdf6c57c52430f8075a0a41d6/README.vin#L562-L586
 , withPm ? [ "hydra" "gforker" ]
 , pmix
+# PMIX support is likely incompatible with process managers (`--with-pm`)
+# https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1432601476
 , pmixSupport ? false
 } :
 
@@ -57,8 +59,8 @@ stdenv.mkDerivation  rec {
   '';
 
   meta = with lib; {
-    # --with-pmix silently disables gforker
-    broken = ((builtins.elem "gforker" processManagers) && pmixSupport);
+    # As far as we know, --with-pmix silently disables all of `--with-pm`
+    broken = pmixSupport && processManagers != [ ];
 
     description = "Implementation of the Message Passing Interface (MPI) standard";
 
