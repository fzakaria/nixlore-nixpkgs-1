From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mumps: refactor makeFlags with toString
Date: Tue, 29 Oct 2024 14:12:00 +0000
Message-ID: <352118.patch.c7b5a3c90465@nixpkgs.nixlore.dev>
In-Reply-To: <352118@nixpkgs.nixlore.dev>
References: <352118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352118/commits/c7b5a3c9046531b8d13829b0ff2783db0093a3ef
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 100 +++++++++++++++---------------
 1 file changed, 51 insertions(+), 49 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index d26037ce9dfc..f2fbf36f120b 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -19,42 +19,6 @@
 }:
 assert withParmetis -> mpiSupport;
 assert withPtScotch -> mpiSupport;
-let
-  profile = if mpiSupport then "debian.PAR" else "debian.SEQ";
-  metisFlags =
-    if withParmetis then
-      ''
-        IMETIS="-I${parmetis}/include -I${metis}/include" \
-        LMETIS="-L${parmetis}/lib -lparmetis -L${metis}/lib -lmetis"
-      ''
-    else
-      ''
-        IMETIS=-I${metis}/include \
-        LMETIS="-L${metis}/lib -lmetis"
-      '';
-  scotchFlags =
-    if withPtScotch then
-      ''
-        ISCOTCH=-I${scotch.dev}/include \
-        LSCOTCH="-L${scotch}/lib -lptscotch -lptesmumps -lptscotcherr"
-      ''
-    else
-      ''
-        ISCOTCH=-I${scotch.dev}/include \
-        LSCOTCH="-L${scotch}/lib -lesmumps -lscotch -lscotcherr"
-      '';
-  macroFlags =
-    "-Dmetis -Dpord -Dscotch"
-    + lib.optionalString withParmetis " -Dparmetis"
-    + lib.optionalString withPtScotch " -Dptscotch";
-  # Optimized options
-  # Disable -fopenmp in lines below to benefit from OpenMP
-  optFlags = ''
-    OPTF="-O3 -fallow-argument-mismatch" \
-    OPTL="-O3" \
-    OPTC="-O3"
-  '';
-in
 stdenv.mkDerivation (finalAttrs: {
   name = "mumps";
   version = "5.7.3";
@@ -70,25 +34,63 @@ stdenv.mkDerivation (finalAttrs: {
       "-Wl,-install_name,$out/lib/libmumps_common"
   '';
 
-  configurePhase = ''
-    cp Make.inc/Makefile.${profile} ./Makefile.inc
-  '';
+  configurePhase =
+    let
+      profile = if mpiSupport then "debian.PAR" else "debian.SEQ";
+    in
+    ''
+      cp Make.inc/Makefile.${profile} ./Makefile.inc
+    '';
 
   enableParallelBuilding = true;
 
+  LMETIS = toString ([ "-lmetis" ] ++ lib.optional withParmetis "-lparmetis");
+  LSCOTCH = toString (
+    if withPtScotch then
+      [
+        "-lptscotch"
+        "-lptesmumps"
+        "-lptscotcherr"
+      ]
+    else
+      [
+        "-lesmumps"
+        "-lscotch"
+        "-lscotcherr"
+      ]
+  );
+  ORDERINGSF = toString (
+    [
+      "-Dmetis"
+      "-Dpord"
+      "-Dscotch"
+    ]
+    ++ lib.optional withParmetis "-Dparmetis"
+    ++ lib.optional withPtScotch "-Dptscotch"
+  );
+  OPTF = toString [
+    "-O3"
+    "-fallow-argument-mismatch"
+  ];
+
   preBuild = ''
-    makeFlagsArray+=(${metisFlags} ${scotchFlags} ORDERINGSF="${macroFlags}" ${optFlags})
+    makeFlagsArray+=(
+      ISCOTCH=-I${scotch.dev}/include
+      LSCOTCH="$LSCOTCH"
+      LMETIS="$LMETIS"
+      ORDERINGSF="$ORDERINGSF"
+      OPTF="$OPTF"
+      OPTC=-O3
+      OPTL=-O3
+      SCALAP=-lscalapack
+      allshared
+    )
   '';
 
-  makeFlags =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "SONAME="
-      "LIBEXT_SHARED=.dylib"
-    ]
-    ++ [
-      "SCALAP=-lscalapack"
-      "allshared"
-    ];
+  makeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    "SONAME="
+    "LIBEXT_SHARED=.dylib"
+  ];
 
   installPhase =
     ''
