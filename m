From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] edk2: reformat with nixfmt
Date: Sun, 07 Jul 2024 14:01:22 +0000
Message-ID: <325267.patch.3b46afff595e@nixpkgs.nixlore.dev>
In-Reply-To: <325267@nixpkgs.nixlore.dev>
References: <325267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325267/commits/3b46afff595e9349d1b51dc9dd344d39e6d54d1e
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2/package.nix | 305 ++++++++++++++++---------------
 1 file changed, 161 insertions(+), 144 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index 9c7acccd4c05..c82cddc1f677 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -1,153 +1,170 @@
-{ stdenv
-, fetchFromGitHub
-, fetchpatch
-, libuuid
-, bc
-, lib
-, buildPackages
-, nix-update-script
+{
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  libuuid,
+  bc,
+  lib,
+  buildPackages,
+  nix-update-script,
 }:
 
 let
-  pythonEnv = buildPackages.python3.withPackages (ps: [ps.tkinter]);
-
-targetArch = if stdenv.isi686 then
-  "IA32"
-else if stdenv.isx86_64 then
-  "X64"
-else if stdenv.isAarch32 then
-  "ARM"
-else if stdenv.isAarch64 then
-  "AARCH64"
-else if stdenv.hostPlatform.isRiscV64 then
-  "RISCV64"
-else
-  throw "Unsupported architecture";
-
-buildType = if stdenv.isDarwin then
-    "CLANGPDB"
-  else
-    "GCC5";
-
-edk2 = stdenv.mkDerivation {
-  pname = "edk2";
-  version = "202405";
-
-  patches = [
-    # pass targetPrefix as an env var
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/edk2/raw/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/0021-Tweak-the-tools_def-to-support-cross-compiling.patch";
-      hash = "sha256-E1/fiFNVx0aB1kOej2DJ2DlBIs9tAAcxoedym2Zhjxw=";
-    })
-    # https://github.com/tianocore/edk2/pull/5658
-    (fetchpatch {
-      url = "https://github.com/tianocore/edk2/commit/a34ff4a8f69a7b8a52b9b299153a8fac702c7df1.patch";
-      hash = "sha256-u+niqwjuLV5tNPykW4xhb7PW2XvUmXhx5uvftG1UIbU=";
-    })
-  ];
-
-  src = fetchFromGitHub {
-    owner = "tianocore";
-    repo = "edk2";
-    rev = "edk2-stable${edk2.version}";
-    fetchSubmodules = true;
-    # Note: Hash changes whenever OpenSSL package is upgraded,
-    #       whenever upgrading edk2 check for concurrent OpenSSL upgrades
-    hash = "sha256-4JDeA4QBa/FYqgHi5l6FT9EdcTtFvIbKzO+ywT1BsC8=";
-
-    # We don't want EDK2 to keep track of OpenSSL,
-    # they're frankly bad at it.
-    postFetch = ''
-      rm -rf $out/CryptoPkg/Library/OpensslLib/openssl
-      mkdir -p $out/CryptoPkg/Library/OpensslLib/openssl
-      tar --strip-components=1 -xf ${buildPackages.openssl.src} -C $out/CryptoPkg/Library/OpensslLib/openssl
-
-      # Fix missing INT64_MAX include that edk2 explicitly does not provide
-      # via it's own <stdint.h>. Let's pull in openssl's definition instead:
-      sed -i $out/CryptoPkg/Library/OpensslLib/openssl/crypto/property/property_parse.c \
-          -e '1i #include "internal/numbers.h"'
-    '';
-  };
-
-  nativeBuildInputs = [ pythonEnv ];
-  depsBuildBuild = [ buildPackages.stdenv.cc buildPackages.bash ];
-  depsHostHost = [ libuuid ];
-  strictDeps = true;
-
-  # trick taken from https://src.fedoraproject.org/rpms/edk2/blob/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/edk2.spec#_319
-  ${"GCC5_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;
-
-  makeFlags = [ "-C BaseTools" ];
-
-  env.NIX_CFLAGS_COMPILE = "-Wno-return-type"
-    + lib.optionalString (stdenv.cc.isGNU) " -Wno-error=stringop-truncation"
-    + lib.optionalString (stdenv.isDarwin) " -Wno-error=macro-redefined";
-
-  hardeningDisable = [ "format" "fortify" ];
-
-  installPhase = ''
-    mkdir -vp $out
-    mv -v BaseTools $out
-    mv -v edksetup.sh $out
-    # patchShebangs fails to see these when cross compiling
-    for i in $out/BaseTools/BinWrappers/PosixLike/*; do
-      chmod +x "$i"
-      patchShebangs --build "$i"
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Intel EFI development kit";
-    homepage = "https://github.com/tianocore/tianocore.github.io/wiki/EDK-II/";
-    changelog = "https://github.com/tianocore/edk2/releases/tag/edk2-stable${edk2.version}";
-    license = licenses.bsd2;
-    platforms = with platforms; aarch64 ++ arm ++ i686 ++ x86_64 ++ riscv64;
-  };
-
-  passthru = {
-    updateScript = nix-update-script { };
-
-    mkDerivation = projectDscPath: attrsOrFun: stdenv.mkDerivation (finalAttrs:
-    let
-      attrs = lib.toFunction attrsOrFun finalAttrs;
-    in
-    {
-      inherit (edk2) src;
-
-      depsBuildBuild = [ buildPackages.stdenv.cc ] ++ attrs.depsBuildBuild or [];
-      nativeBuildInputs = [ bc pythonEnv ] ++ attrs.nativeBuildInputs or [];
-      strictDeps = true;
-
-      ${"GCC5_${targetArch}_PREFIX"}=stdenv.cc.targetPrefix;
-
-      prePatch = ''
-        rm -rf BaseTools
-        ln -sv ${buildPackages.edk2}/BaseTools BaseTools
-      '';
-
-      configurePhase = ''
-        runHook preConfigure
-        export WORKSPACE="$PWD"
-        . ${buildPackages.edk2}/edksetup.sh BaseTools
-        runHook postConfigure
-      '';
-
-      buildPhase = ''
-        runHook preBuild
-        build -a ${targetArch} -b ${attrs.buildConfig or "RELEASE"} -t ${buildType} -p ${projectDscPath} -n $NIX_BUILD_CORES $buildFlags
-        runHook postBuild
+  pythonEnv = buildPackages.python3.withPackages (ps: [ ps.tkinter ]);
+
+  targetArch =
+    if stdenv.isi686 then
+      "IA32"
+    else if stdenv.isx86_64 then
+      "X64"
+    else if stdenv.isAarch32 then
+      "ARM"
+    else if stdenv.isAarch64 then
+      "AARCH64"
+    else if stdenv.hostPlatform.isRiscV64 then
+      "RISCV64"
+    else
+      throw "Unsupported architecture";
+
+  buildType = if stdenv.isDarwin then "CLANGPDB" else "GCC5";
+
+  edk2 = stdenv.mkDerivation {
+    pname = "edk2";
+    version = "202405";
+
+    patches = [
+      # pass targetPrefix as an env var
+      (fetchpatch {
+        url = "https://src.fedoraproject.org/rpms/edk2/raw/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/0021-Tweak-the-tools_def-to-support-cross-compiling.patch";
+        hash = "sha256-E1/fiFNVx0aB1kOej2DJ2DlBIs9tAAcxoedym2Zhjxw=";
+      })
+      # https://github.com/tianocore/edk2/pull/5658
+      (fetchpatch {
+        url = "https://github.com/tianocore/edk2/commit/a34ff4a8f69a7b8a52b9b299153a8fac702c7df1.patch";
+        hash = "sha256-u+niqwjuLV5tNPykW4xhb7PW2XvUmXhx5uvftG1UIbU=";
+      })
+    ];
+
+    src = fetchFromGitHub {
+      owner = "tianocore";
+      repo = "edk2";
+      rev = "edk2-stable${edk2.version}";
+      fetchSubmodules = true;
+      # Note: Hash changes whenever OpenSSL package is upgraded,
+      #       whenever upgrading edk2 check for concurrent OpenSSL upgrades
+      hash = "sha256-4JDeA4QBa/FYqgHi5l6FT9EdcTtFvIbKzO+ywT1BsC8=";
+
+      # We don't want EDK2 to keep track of OpenSSL,
+      # they're frankly bad at it.
+      postFetch = ''
+        rm -rf $out/CryptoPkg/Library/OpensslLib/openssl
+        mkdir -p $out/CryptoPkg/Library/OpensslLib/openssl
+        tar --strip-components=1 -xf ${buildPackages.openssl.src} -C $out/CryptoPkg/Library/OpensslLib/openssl
+
+        # Fix missing INT64_MAX include that edk2 explicitly does not provide
+        # via it's own <stdint.h>. Let's pull in openssl's definition instead:
+        sed -i $out/CryptoPkg/Library/OpensslLib/openssl/crypto/property/property_parse.c \
+            -e '1i #include "internal/numbers.h"'
       '';
+    };
+
+    nativeBuildInputs = [ pythonEnv ];
+    depsBuildBuild = [
+      buildPackages.stdenv.cc
+      buildPackages.bash
+    ];
+    depsHostHost = [ libuuid ];
+    strictDeps = true;
+
+    # trick taken from https://src.fedoraproject.org/rpms/edk2/blob/08f2354cd280b4ce5a7888aa85cf520e042955c3/f/edk2.spec#_319
+    ${"GCC5_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;
+
+    makeFlags = [ "-C BaseTools" ];
+
+    env.NIX_CFLAGS_COMPILE =
+      "-Wno-return-type"
+      + lib.optionalString (stdenv.cc.isGNU) " -Wno-error=stringop-truncation"
+      + lib.optionalString (stdenv.isDarwin) " -Wno-error=macro-redefined";
+
+    hardeningDisable = [
+      "format"
+      "fortify"
+    ];
+
+    installPhase = ''
+      mkdir -vp $out
+      mv -v BaseTools $out
+      mv -v edksetup.sh $out
+      # patchShebangs fails to see these when cross compiling
+      for i in $out/BaseTools/BinWrappers/PosixLike/*; do
+        chmod +x "$i"
+        patchShebangs --build "$i"
+      done
+    '';
 
-      installPhase = ''
-        runHook preInstall
-        mv -v Build/*/* $out
-        runHook postInstall
-      '';
-    } // removeAttrs attrs [ "nativeBuildInputs" "depsBuildBuild" ]);
+    enableParallelBuilding = true;
+
+    meta = with lib; {
+      description = "Intel EFI development kit";
+      homepage = "https://github.com/tianocore/tianocore.github.io/wiki/EDK-II/";
+      changelog = "https://github.com/tianocore/edk2/releases/tag/edk2-stable${edk2.version}";
+      license = licenses.bsd2;
+      platforms = with platforms; aarch64 ++ arm ++ i686 ++ x86_64 ++ riscv64;
+    };
+
+    passthru = {
+      updateScript = nix-update-script { };
+
+      mkDerivation =
+        projectDscPath: attrsOrFun:
+        stdenv.mkDerivation (
+          finalAttrs:
+          let
+            attrs = lib.toFunction attrsOrFun finalAttrs;
+          in
+          {
+            inherit (edk2) src;
+
+            depsBuildBuild = [ buildPackages.stdenv.cc ] ++ attrs.depsBuildBuild or [ ];
+            nativeBuildInputs = [
+              bc
+              pythonEnv
+            ] ++ attrs.nativeBuildInputs or [ ];
+            strictDeps = true;
+
+            ${"GCC5_${targetArch}_PREFIX"} = stdenv.cc.targetPrefix;
+
+            prePatch = ''
+              rm -rf BaseTools
+              ln -sv ${buildPackages.edk2}/BaseTools BaseTools
+            '';
+
+            configurePhase = ''
+              runHook preConfigure
+              export WORKSPACE="$PWD"
+              . ${buildPackages.edk2}/edksetup.sh BaseTools
+              runHook postConfigure
+            '';
+
+            buildPhase = ''
+              runHook preBuild
+              build -a ${targetArch} -b ${attrs.buildConfig or "RELEASE"} -t ${buildType} -p ${projectDscPath} -n $NIX_BUILD_CORES $buildFlags
+              runHook postBuild
+            '';
+
+            installPhase = ''
+              runHook preInstall
+              mv -v Build/*/* $out
+              runHook postInstall
+            '';
+          }
+          // removeAttrs attrs [
+            "nativeBuildInputs"
+            "depsBuildBuild"
+          ]
+        );
+    };
   };
-};
 
 in
 
