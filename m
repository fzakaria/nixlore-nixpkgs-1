From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] mumps: build on darwin
Date: Thu, 08 Aug 2024 21:54:49 +0000
Message-ID: <333314.patch.4ef2027dcad9@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314/commits/4ef2027dcad91687ca8d26f90ca786106ca2b524
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mumps/package.nix | 66 ++++++++++++++++++++++++++++---
 1 file changed, 60 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/mumps/package.nix b/pkgs/by-name/mu/mumps/package.nix
index 978ee246084a..a02d7901617e 100644
--- a/pkgs/by-name/mu/mumps/package.nix
+++ b/pkgs/by-name/mu/mumps/package.nix
@@ -26,11 +26,17 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  postPatch = ''
-    # Compatibility with coin-or-mumps version
-    # https://github.com/coin-or-tools/ThirdParty-Mumps/blob/stable/3.0/get.Mumps#L66
-    cp libseq/mpi.h libseq/mumps_mpi.h
-  '';
+  postPatch =
+    ''
+      # Compatibility with coin-or-mumps version
+      # https://github.com/coin-or-tools/ThirdParty-Mumps/blob/stable/3.0/get.Mumps#L66
+      cp libseq/mpi.h libseq/mumps_mpi.h
+    ''
+    + lib.optionalString stdenv.isDarwin ''
+      substituteInPlace src/Makefile --replace-fail \
+        "-Wl,\''$(SONAME),libmumps_common" \
+        "-Wl,-install_name,$out/lib/libmumps_common"
+    '';
 
   configurePhase = ''
     cp Make.inc/Makefile.debian.SEQ ./Makefile.inc
@@ -67,11 +73,59 @@ stdenv.mkDerivation (finalAttrs: {
     scotch
   ];
 
+  preFixup = lib.optionalString stdenv.isDarwin ''
+    install_name_tool \
+      -change    libmpiseq.dylib \
+        $out/lib/libmpiseq.dylib \
+      -change    libpord.dylib \
+        $out/lib/libpord.dylib \
+        $out/lib/libmumps_common.dylib
+    install_name_tool \
+      -change    libmpiseq.dylib \
+        $out/lib/libmpiseq.dylib \
+      -change    libpord.dylib \
+        $out/lib/libpord.dylib \
+      -id \
+        $out/lib/libcmumps.dylib \
+        $out/lib/libcmumps.dylib
+    install_name_tool \
+      -change    libmpiseq.dylib \
+        $out/lib/libmpiseq.dylib \
+      -change    libpord.dylib \
+        $out/lib/libpord.dylib \
+      -id \
+        $out/lib/libdmumps.dylib \
+        $out/lib/libdmumps.dylib
+    install_name_tool \
+      -change    libmpiseq.dylib \
+        $out/lib/libmpiseq.dylib \
+      -change    libpord.dylib \
+        $out/lib/libpord.dylib \
+      -id \
+        $out/lib/libsmumps.dylib \
+        $out/lib/libsmumps.dylib
+    install_name_tool \
+      -change    libmpiseq.dylib \
+        $out/lib/libmpiseq.dylib \
+      -change    libpord.dylib \
+        $out/lib/libpord.dylib \
+      -id \
+        $out/lib/libzmumps.dylib \
+        $out/lib/libzmumps.dylib
+    install_name_tool \
+      -id \
+        $out/lib/libmpiseq.dylib \
+        $out/lib/libmpiseq.dylib
+    install_name_tool \
+      -id \
+        $out/lib/libpord.dylib \
+        $out/lib/libpord.dylib
+  '';
+
   meta = {
     description = "MUltifrontal Massively Parallel sparse direct Solver";
     homepage = "http://mumps-solver.org/";
     license = lib.licenses.cecill-c;
     maintainers = with lib.maintainers; [ nim65s ];
-    broken = stdenv.isDarwin;
   };
 })
