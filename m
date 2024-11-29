From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x265: format
Date: Fri, 29 Nov 2024 12:32:32 +0000
Message-ID: <360117.patch.f1f383cc5e2f@nixpkgs.nixlore.dev>
In-Reply-To: <360117@nixpkgs.nixlore.dev>
References: <360117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360117/commits/f1f383cc5e2fc1406fc8cba27c16e9254f069b38
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 196 +++++++++++++++++--------------
 1 file changed, 111 insertions(+), 85 deletions(-)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index a436a59aead7..b723839c382a 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -1,25 +1,30 @@
-{ lib
-, gccStdenv
-, stdenv
-, fetchurl
-, cmake
-, nasm
+{
+  lib,
+  gccStdenv,
+  stdenv,
+  fetchurl,
+  cmake,
+  nasm,
 
   # NUMA support enabled by default on NUMA platforms:
-, numaSupport ? (stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64))
-, numactl
+  numaSupport ? (
+    stdenv.hostPlatform.isLinux && (stdenv.hostPlatform.isx86 || stdenv.hostPlatform.isAarch64)
+  ),
+  numactl,
 
   # Multi bit-depth support (8bit+10bit+12bit):
-, multibitdepthSupport ? (stdenv.hostPlatform.is64bit && !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux))
+  multibitdepthSupport ? (
+    stdenv.hostPlatform.is64bit && !(stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux)
+  ),
 
   # Other options:
-, cliSupport ? true # Build standalone CLI application
-, custatsSupport ? false # Internal profiling of encoder work
-, debugSupport ? false # Run-time sanity checks (debugging)
-, ppaSupport ? false # PPA profiling instrumentation
-, unittestsSupport ? stdenv.hostPlatform.isx86_64 # Unit tests - only testing x64 assembly
-, vtuneSupport ? false # Vtune profiling instrumentation
-, werrorSupport ? false # Warnings as errors
+  cliSupport ? true, # Build standalone CLI application
+  custatsSupport ? false, # Internal profiling of encoder work
+  debugSupport ? false, # Run-time sanity checks (debugging)
+  ppaSupport ? false, # PPA profiling instrumentation
+  unittestsSupport ? stdenv.hostPlatform.isx86_64, # Unit tests - only testing x64 assembly
+  vtuneSupport ? false, # Vtune profiling instrumentation
+  werrorSupport ? false, # Warnings as errors
 }:
 
 let
@@ -32,7 +37,10 @@ stdenv.mkDerivation rec {
   pname = "x265";
   version = "3.6";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   # Check that x265Version.txt contains the expected version number
   # whether we fetch a source tarball or a tag from the git repo
@@ -47,62 +55,74 @@ stdenv.mkDerivation rec {
 
   sourceRoot = "x265_${version}/source";
 
-  postPatch = ''
-    substituteInPlace cmake/Version.cmake \
-      --replace "unknown" "${version}" \
-      --replace "0.0" "${version}"
-  ''
-  # There is broken and complicated logic when setting X265_LATEST_TAG for
-  # mingwW64 builds. This bypasses the logic by setting it at the end of the
-  # file
-  + lib.optionalString stdenv.hostPlatform.isMinGW ''
-    echo 'set(X265_LATEST_TAG "${version}")' >> ./cmake/Version.cmake
-  '';
-
-  nativeBuildInputs = [ cmake nasm ] ++ lib.optionals (numaSupport) [ numactl ];
-
-  cmakeFlags = [
-    "-Wno-dev"
-    (mkFlag custatsSupport "DETAILED_CU_STATS")
-    (mkFlag debugSupport "CHECKED_BUILD")
-    (mkFlag ppaSupport "ENABLE_PPA")
-    (mkFlag vtuneSupport "ENABLE_VTUNE")
-    (mkFlag werrorSupport "WARNINGS_AS_ERRORS")
-  ]
+  postPatch =
+    ''
+      substituteInPlace cmake/Version.cmake \
+        --replace "unknown" "${version}" \
+        --replace "0.0" "${version}"
+    ''
+    # There is broken and complicated logic when setting X265_LATEST_TAG for
+    # mingwW64 builds. This bypasses the logic by setting it at the end of the
+    # file
+    + lib.optionalString stdenv.hostPlatform.isMinGW ''
+      echo 'set(X265_LATEST_TAG "${version}")' >> ./cmake/Version.cmake
+    '';
+
+  nativeBuildInputs = [
+    cmake
+    nasm
+  ] ++ lib.optionals (numaSupport) [ numactl ];
+
+  cmakeFlags =
+    [
+      "-Wno-dev"
+      (mkFlag custatsSupport "DETAILED_CU_STATS")
+      (mkFlag debugSupport "CHECKED_BUILD")
+      (mkFlag ppaSupport "ENABLE_PPA")
+      (mkFlag vtuneSupport "ENABLE_VTUNE")
+      (mkFlag werrorSupport "WARNINGS_AS_ERRORS")
+    ]
     # Clang does not support the endfunc directive so use GCC.
-    ++ lib.optional (stdenv.cc.isClang && !stdenv.targetPlatform.isDarwin) "-DCMAKE_ASM_COMPILER=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc";
-
-  cmakeStaticLibFlags = [
-    "-DHIGH_BIT_DEPTH=ON"
-    "-DENABLE_CLI=OFF"
-    "-DENABLE_SHARED=OFF"
-    "-DEXPORT_C_API=OFF"
-  ] ++ lib.optionals stdenv.hostPlatform.isPower [
-    "-DENABLE_ALTIVEC=OFF" # https://bitbucket.org/multicoreware/x265_git/issues/320/fail-to-build-on-power8-le
-  ] ++ lib.optionals isCross [
-    (mkFlag stdenv.hostPlatform.isAarch32 "CROSS_COMPILE_ARM")
-    (mkFlag stdenv.hostPlatform.isAarch64 "CROSS_COMPILE_ARM64")
-  ];
-
-  preConfigure = lib.optionalString multibitdepthSupport ''
-    cmake -B build-10bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags
-    cmake -B build-12bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags -DMAIN12=ON
-    cmakeFlagsArray+=(
-      -DEXTRA_LIB="x265-10.a;x265-12.a"
-      -DEXTRA_LINK_FLAGS=-L.
-      -DLINKED_10BIT=ON
-      -DLINKED_12BIT=ON
-    )
-  '' + ''
-    cmakeFlagsArray+=(
-      -DGIT_ARCHETYPE=1 # https://bugs.gentoo.org/814116
-      ${mkFlag (!stdenv.hostPlatform.isStatic) "ENABLE_SHARED"}
-      -DHIGH_BIT_DEPTH=OFF
-      -DENABLE_HDR10_PLUS=ON
-      ${mkFlag cliSupport "ENABLE_CLI"}
-      ${mkFlag unittestsSupport "ENABLE_TESTS"}
-    )
-  '';
+    ++ lib.optional (
+      stdenv.cc.isClang && !stdenv.targetPlatform.isDarwin
+    ) "-DCMAKE_ASM_COMPILER=${gccStdenv.cc}/bin/${gccStdenv.cc.targetPrefix}gcc";
+
+  cmakeStaticLibFlags =
+    [
+      "-DHIGH_BIT_DEPTH=ON"
+      "-DENABLE_CLI=OFF"
+      "-DENABLE_SHARED=OFF"
+      "-DEXPORT_C_API=OFF"
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isPower [
+      "-DENABLE_ALTIVEC=OFF" # https://bitbucket.org/multicoreware/x265_git/issues/320/fail-to-build-on-power8-le
+    ]
+    ++ lib.optionals isCross [
+      (mkFlag stdenv.hostPlatform.isAarch32 "CROSS_COMPILE_ARM")
+      (mkFlag stdenv.hostPlatform.isAarch64 "CROSS_COMPILE_ARM64")
+    ];
+
+  preConfigure =
+    lib.optionalString multibitdepthSupport ''
+      cmake -B build-10bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags
+      cmake -B build-12bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags -DMAIN12=ON
+      cmakeFlagsArray+=(
+        -DEXTRA_LIB="x265-10.a;x265-12.a"
+        -DEXTRA_LINK_FLAGS=-L.
+        -DLINKED_10BIT=ON
+        -DLINKED_12BIT=ON
+      )
+    ''
+    + ''
+      cmakeFlagsArray+=(
+        -DGIT_ARCHETYPE=1 # https://bugs.gentoo.org/814116
+        ${mkFlag (!stdenv.hostPlatform.isStatic) "ENABLE_SHARED"}
+        -DHIGH_BIT_DEPTH=OFF
+        -DENABLE_HDR10_PLUS=ON
+        ${mkFlag cliSupport "ENABLE_CLI"}
+        ${mkFlag unittestsSupport "ENABLE_TESTS"}
+      )
+    '';
 
   # Builds 10bits and 12bits static libs on the side if multi bit-depth is wanted
   # (we are in x265_<version>/source/build)
@@ -114,27 +134,33 @@ stdenv.mkDerivation rec {
   '';
 
   doCheck = unittestsSupport;
+
   checkPhase = ''
     runHook preCheck
+
     ./test/TestBench
+
     runHook postCheck
   '';
 
-  postInstall = ''
-    rm -f ${placeholder "out"}/lib/*.a
-  ''
-  # For mingw, libs are located in $out/bin not $out/lib
-  + lib.optionalString stdenv.hostPlatform.isMinGW ''
-    ln -s $out/bin/*.dll $out/lib
-  '';
+  postInstall =
+    ''
+      rm -f ${placeholder "out"}/lib/*.a
+    ''
+    # For mingw, libs are located in $out/bin not $out/lib
+    + lib.optionalString stdenv.hostPlatform.isMinGW ''
+      ln -s $out/bin/*.dll $out/lib
+    '';
 
-  meta = with lib; {
+  meta = {
     description = "Library for encoding H.265/HEVC video streams";
     mainProgram = "x265";
-    homepage = "https://www.x265.org/";
-    changelog = "https://x265.readthedocs.io/en/master/releasenotes.html#version-${lib.strings.replaceStrings ["."] ["-"] version}";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ codyopel ];
-    platforms = platforms.all;
+    homepage = "https://www.x265.org";
+    changelog = "https://x265.readthedocs.io/en/master/releasenotes.html#version-${
+      lib.strings.replaceStrings [ "." ] [ "-" ] version
+    }";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ codyopel ];
+    platforms = lib.platforms.all;
   };
 }
