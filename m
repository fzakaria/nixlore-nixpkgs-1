From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] mpich: build with slurms libpmi2 support
Date: Tue, 23 Jan 2024 03:09:27 +0000
Message-ID: <283071.patch.6209ea140e35@nixpkgs.nixlore.dev>
In-Reply-To: <283071@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071/commits/6209ea140e354eb6b656fc60a497405f39ba53da
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3114e09f2c5de858748d91e16ed1da62e79f9a51)
---
 pkgs/development/libraries/mpich/default.nix | 115 ++++++++++++++++---
 pkgs/top-level/all-packages.nix              |   5 +-
 2 files changed, 102 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 80ab2aa5e8f9..38a060570e61 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -14,16 +14,34 @@
   # cf. https://github.com/pmodels/mpich/blob/b80a6d7c24defe7cdf6c57c52430f8075a0a41d6/README.vin#L562-L586
   withPm ? [
     "hydra"
+  ] ++ lib.optionals (withPmi == "pmi1") [
     "gforker"
   ],
   pmix,
   # PMIX support is likely incompatible with process managers (`--with-pm`)
   # https://github.com/NixOS/nixpkgs/pull/274804#discussion_r1432601476
-  pmixSupport ? false,
+  enablePmix ? false,
+  withPmi ? if enablePmix then "pmix" else "pmi2",
+  # --with-pmilib is a transitionary interface, update with 4.2.0
+  withPmilib ? if enablePmix then "default" else "slurm",
+  enablePmi1 ? false,
+  enablePmi2 ? !enablePmix,
+  slurm,
 }:
 
 let
   withPmStr = if withPm != [ ] then builtins.concatStringsSep ":" withPm else "no";
+
+  # MPICH doesn't support the autoconf-style --without-feature and
+  # --disable-feature flags:
+  mpichWith =
+    cond: feature:
+    assert builtins.isBool cond;
+    if cond then "--with-${feature}" else "--with-${feature}=no";
+  mpichWithAs =
+    cond: feature: value:
+    assert builtins.isBool cond;
+    if cond then "--with-${feature}=${value}" else "--with-${feature}=no";
 in
 
 assert (ch4backend.pname == "ucx" || ch4backend.pname == "libfabric");
@@ -39,23 +57,49 @@ stdenv.mkDerivation  rec {
 
   outputs = [ "out" "doc" "man" ];
 
-  configureFlags = [
-    "--enable-shared"
-    "--with-pm=${withPmStr}"
-  ] ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
-    "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
-    "FCFLAGS=-fallow-argument-mismatch"
-  ] ++ lib.optionals pmixSupport [
-    "--with-pmix"
-  ];
+  configureFlags =
+    [
+      "--enable-shared"
+      (mpichWithAs true "pm" withPmStr)
+      (mpichWithAs true "pmi" withPmi)
+      (mpichWithAs true "pmilib" withPmilib)
 
-  enableParallelBuilding = true;
+      # --with-pmi{1,2,x} declared at
+      # https://github.com/pmodels/mpich/blob/c2f04da1b3371b0e85c77761649adfa30a0f5269/configure.ac#L1537-L1539
+      (mpichWith enablePmix "pmix")
+    ]
+    ++ lib.optionals (enablePmi1 != null) [
+      (mpichWith enablePmi1 "pmi1")
+    ]
+    ++ lib.optionals (enablePmi2 != null) [
+      (mpichWith enablePmi2 "pmi2")
+    ]
+    ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
+      "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
+      "FCFLAGS=-fallow-argument-mismatch"
+    ];
 
-  nativeBuildInputs = [ gfortran python3 ];
-  buildInputs = [ perl openssh hwloc ]
-    ++ lib.optional (!stdenv.isDarwin) ch4backend
-    ++ lib.optional pmixSupport pmix;
+  enableParallelBuilding = true;
 
+  nativeBuildInputs = [
+    gfortran
+    python3
+  ];
+  buildInputs =
+    [
+      perl
+      openssh
+      hwloc
+      (lib.getLib slurm)
+      (lib.getDev slurm)
+    ]
+    ++ lib.optionals (enablePmi1 != null && enablePmi1) [
+      # Slurm's libpmi.so currently hard-codes a path to $out,
+      # so we put it in the same output as the binaries
+      (lib.getBin slurm)
+    ]
+    ++ lib.optionals (!stdenv.isDarwin) [ ch4backend ]
+    ++ lib.optionals enablePmix [ pmix ];
 
   doCheck = true;
 
@@ -67,8 +111,45 @@ stdenv.mkDerivation  rec {
   '';
 
   meta = with lib; {
-    # As far as we know, --with-pmix silently disables all of `--with-pm`
-    broken = pmixSupport && withPm != [ ];
+    broken =
+      let
+        anyFailed = builtins.any (x: !x);
+      in
+      anyFailed [
+        # As far as we know, --with-pmix silently disables all of `--with-pm`
+        (enablePmix -> withPm == [ ])
+        (enablePmix -> !(enablePmi1 || enablePmi2))
+
+        (!(enablePmi1 && enablePmi2)) # Reconsider with 4.2.*
+
+        # Mirroring
+        # https://github.com/pmodels/mpich/blob/v4.1.2/configure.ac#L1476-L1514
+        #
+        # This gets simplified with 4.2.*
+        (builtins.elem withPmi [
+          null
+          "bgq"
+          "cray"
+          "default"
+          "pmi1"
+          "pmi2"
+          "pmi2/simple"
+          "pmix"
+          "simple"
+          "slurm"
+        ])
+
+        (builtins.elem enablePmi1 [
+          null
+          true
+          false
+        ])
+        (builtins.elem enablePmi2 [
+          null
+          true
+          false
+        ])
+      ];
 
     description = "Implementation of the Message Passing Interface (MPI) standard";
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70421bfffb60..465f4dbbbbb5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24049,7 +24049,10 @@ with pkgs;
     ch4backend = libfabric;
   };
 
-  mpich-pmix = mpich.override { pmixSupport = true; withPm = [ ]; };
+  mpich-pmix = mpich.override {
+    enablePmix = true;
+    withPm = [ ];
+  };
 
   mstpd = callPackage ../os-specific/linux/mstpd { };
 
