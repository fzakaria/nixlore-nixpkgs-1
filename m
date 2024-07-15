From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/20] openmpi: another nixfmt-rfc-style
Date: Mon, 15 Jul 2024 17:47:32 +0000
Message-ID: <327438.patch.75897919c757@nixpkgs.nixlore.dev>
In-Reply-To: <327438@nixpkgs.nixlore.dev>
References: <327438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327438/commits/75897919c7575d17563bc77235994c7c8245b572
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/openmpi/default.nix | 207 +++++++++---------
 1 file changed, 104 insertions(+), 103 deletions(-)

diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
index 9d3eed1a8dbf..690d4ddf3e44 100644
--- a/pkgs/development/libraries/openmpi/default.nix
+++ b/pkgs/development/libraries/openmpi/default.nix
@@ -107,115 +107,116 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  postInstall = let
-    # The file names we need to iterate are a combination of ${p}${s}, and there
-    # are 7x3 such options. We use lib.mapCartesianProduct to iterate them all.
-    fileNamesToIterate = {
-      p = [
-        "mpi"
-        "shmem"
-        "osh"
-      ];
-      s =
-        [
-          "CC"
-          "c++"
-          "cxx"
-          "cc"
-        ]
-        ++ lib.optionals fortranSupport [
-          "f77"
-          "f90"
-          "fort"
+  postInstall =
+    let
+      # The file names we need to iterate are a combination of ${p}${s}, and there
+      # are 7x3 such options. We use lib.mapCartesianProduct to iterate them all.
+      fileNamesToIterate = {
+        p = [
+          "mpi"
+          "shmem"
+          "osh"
         ];
-    };
-    wrapperDataSubstitutions =
-      {
-        # The attr key is the filename prefix. The list's 1st value is the
-        # compiler=_ line that should be replaced by a compiler=#2 string, where
-        # #2 is the 2nd value in the list.
-        "cc" = [
-          "gcc"
-          "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc"
-        ];
-        "c++" = [
-          "g++"
-          "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++"
-        ];
-      }
-      // lib.optionalAttrs fortranSupport {
-        "fort" = [
-          "gfortran"
-          "${targetPackages.gfortran}/bin/${targetPackages.gfortran.targetPrefix}gfortran"
+        s =
+          [
+            "CC"
+            "c++"
+            "cxx"
+            "cc"
+          ]
+          ++ lib.optionals fortranSupport [
+            "f77"
+            "f90"
+            "fort"
+          ];
+      };
+      wrapperDataSubstitutions =
+        {
+          # The attr key is the filename prefix. The list's 1st value is the
+          # compiler=_ line that should be replaced by a compiler=#2 string, where
+          # #2 is the 2nd value in the list.
+          "cc" = [
+            "gcc"
+            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}cc"
+          ];
+          "c++" = [
+            "g++"
+            "${targetPackages.stdenv.cc}/bin/${targetPackages.stdenv.cc.targetPrefix}c++"
+          ];
+        }
+        // lib.optionalAttrs fortranSupport {
+          "fort" = [
+            "gfortran"
+            "${targetPackages.gfortran}/bin/${targetPackages.gfortran.targetPrefix}gfortran"
+          ];
+        };
+      # The -wrapper-data.txt files that are not symlinks, need to be iterated as
+      # well, here they start withw ${part1}${part2}, and we use
+      # lib.mapCartesianProduct as well.
+      wrapperDataFileNames = {
+        part1 = [
+          "mpi"
+          "shmem"
         ];
+        part2 = builtins.attrNames wrapperDataSubstitutions;
       };
-    # The -wrapper-data.txt files that are not symlinks, need to be iterated as
-    # well, here they start withw ${part1}${part2}, and we use
-    # lib.mapCartesianProduct as well.
-    wrapperDataFileNames = {
-      part1 = [
-        "mpi"
-        "shmem"
-      ];
-      part2 = builtins.attrNames wrapperDataSubstitutions;
-    };
-  in ''
-    find $out/lib/ -name "*.la" -exec rm -f \{} \;
-
-    # The main wrapper that all the rest of the commonly used binaries are
-    # symlinked to
-    moveToOutput "bin/opal_wrapper" "''${!outputDev}"
-    # All of the following files are symlinks to opal_wrapper
-    ${lib.pipe fileNamesToIterate [
-      (lib.mapCartesianProduct (
-        { p, s }:
-        ''
-          echo "handling ${p}${s}"
-          moveToOutput "bin/${p}${s}" "''${!outputDev}"
-          moveToOutput "share/openmpi/${p}${s}-wrapper-data.txt" "''${!outputDev}"
-        ''
-      ))
-      (lib.concatStringsSep "\n")
-    ]}
-    # default compilers should be indentical to the
-    # compilers at build time
-    ${lib.pipe wrapperDataFileNames [
-      (lib.mapCartesianProduct (
-        { part1, part2 }:
-        ''
-          substituteInPlace "''${!outputDev}/share/openmpi/${part1}${part2}-wrapper-data.txt" \
-            --replace-fail \
-              compiler=${lib.elemAt wrapperDataSubstitutions.${part2} 0} \
-              compiler=${lib.elemAt wrapperDataSubstitutions.${part2} 1}
-        ''
-      ))
-      (lib.concatStringsSep "\n")
-    ]}
-    # ortecc's files don't have c++ and fort companions so it is handled
-    # outside the Nix concatenations above.
-    moveToOutput "bin/ortecc" "''${!outputDev}"
-    moveToOutput "share/openmpi/ortecc-wrapper-data.txt" "''${!outputDev}"
-    substituteInPlace "''${!outputDev}/share/openmpi/ortecc-wrapper-data.txt" \
-      --replace-fail \
-        compiler=${lib.elemAt wrapperDataSubstitutions.cc 0} \
-        compiler=${lib.elemAt wrapperDataSubstitutions.cc 1}
-
-    for i in orte-info ompi_info oshmem_info; do
-      moveToOutput "bin/$i" "''${!outputDev}"
-    done
-  '';
-
-  postFixup =
+    in
     ''
-      remove-references-to -t "''${!outputDev}" $(readlink -f $out/lib/libopen-pal${stdenv.hostPlatform.extensions.sharedLibrary})
-      remove-references-to -t "''${!outputMan}" $(readlink -f $out/lib/libopen-pal${stdenv.hostPlatform.extensions.sharedLibrary})
-
-      # The path to the wrapper is hard coded in libopen-pal.so, which we just cleared.
-      wrapProgram "''${!outputDev}/bin/opal_wrapper" \
-        --set OPAL_INCLUDEDIR "''${!outputDev}/include" \
-        --set OPAL_PKGDATADIR "''${!outputDev}/share/openmpi"
+      find $out/lib/ -name "*.la" -exec rm -f \{} \;
+
+      # The main wrapper that all the rest of the commonly used binaries are
+      # symlinked to
+      moveToOutput "bin/opal_wrapper" "''${!outputDev}"
+      # All of the following files are symlinks to opal_wrapper
+      ${lib.pipe fileNamesToIterate [
+        (lib.mapCartesianProduct (
+          { p, s }:
+          ''
+            echo "handling ${p}${s}"
+            moveToOutput "bin/${p}${s}" "''${!outputDev}"
+            moveToOutput "share/openmpi/${p}${s}-wrapper-data.txt" "''${!outputDev}"
+          ''
+        ))
+        (lib.concatStringsSep "\n")
+      ]}
+      # default compilers should be indentical to the
+      # compilers at build time
+      ${lib.pipe wrapperDataFileNames [
+        (lib.mapCartesianProduct (
+          { part1, part2 }:
+          ''
+            substituteInPlace "''${!outputDev}/share/openmpi/${part1}${part2}-wrapper-data.txt" \
+              --replace-fail \
+                compiler=${lib.elemAt wrapperDataSubstitutions.${part2} 0} \
+                compiler=${lib.elemAt wrapperDataSubstitutions.${part2} 1}
+          ''
+        ))
+        (lib.concatStringsSep "\n")
+      ]}
+      # ortecc's files don't have c++ and fort companions so it is handled
+      # outside the Nix concatenations above.
+      moveToOutput "bin/ortecc" "''${!outputDev}"
+      moveToOutput "share/openmpi/ortecc-wrapper-data.txt" "''${!outputDev}"
+      substituteInPlace "''${!outputDev}/share/openmpi/ortecc-wrapper-data.txt" \
+        --replace-fail \
+          compiler=${lib.elemAt wrapperDataSubstitutions.cc 0} \
+          compiler=${lib.elemAt wrapperDataSubstitutions.cc 1}
+
+      for i in orte-info ompi_info oshmem_info; do
+        moveToOutput "bin/$i" "''${!outputDev}"
+      done
     '';
 
+  postFixup = ''
+    remove-references-to -t "''${!outputDev}" $(readlink -f $out/lib/libopen-pal${stdenv.hostPlatform.extensions.sharedLibrary})
+    remove-references-to -t "''${!outputMan}" $(readlink -f $out/lib/libopen-pal${stdenv.hostPlatform.extensions.sharedLibrary})
+
+    # The path to the wrapper is hard coded in libopen-pal.so, which we just cleared.
+    wrapProgram "''${!outputDev}/bin/opal_wrapper" \
+      --set OPAL_INCLUDEDIR "''${!outputDev}/include" \
+      --set OPAL_PKGDATADIR "''${!outputDev}/share/openmpi"
+  '';
+
   doCheck = true;
 
   passthru = {
