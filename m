From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] mpich: build with slurms libpmi2 support
Date: Thu, 28 Dec 2023 14:55:15 +0000
Message-ID: <277349.patch.3114e09f2c5d@nixpkgs.nixlore.dev>
In-Reply-To: <277349@nixpkgs.nixlore.dev>
References: <277349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277349/commits/3114e09f2c5de858748d91e16ed1da62e79f9a51
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mpich/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 6193436e4943..8fbb3185e180 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -20,6 +20,8 @@
   # PMIX support is likely incompatible with process managers (`--with-pm`)
   # https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1432601476
   pmixSupport ? false,
+  withSlurm ? true,
+  slurm,
   nixosTests,
   mpich-pmix,
 }:
@@ -54,6 +56,11 @@ stdenv.mkDerivation rec {
       "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
       "FCFLAGS=-fallow-argument-mismatch"
     ]
+    ++ lib.optionals withSlurm
+    [
+      "--with-pmi=pmi2"
+      "--with-pmilib=slurm"
+    ]
     ++ lib.optionals pmixSupport [ "--with-pmix=${lib.getDev pmix}" ];
 
   enableParallelBuilding = true;
@@ -66,7 +73,9 @@ stdenv.mkDerivation rec {
     perl
     openssh
     hwloc
-  ] ++ lib.optional (!stdenv.isDarwin) ch4backend;
+  ]
+  ++ lib.optionals withSlurm [ (lib.getLib slurm) (lib.getDev slurm) ]
+  ++ lib.optionals (!stdenv.isDarwin) [ ch4backend ];
 
   doCheck = true;
 
