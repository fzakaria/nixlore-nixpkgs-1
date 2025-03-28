From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lixPackageSets.lix_2_92`: init
Date: Fri, 28 Mar 2025 21:09:07 +0000
Message-ID: <393444.c2762522297@nixpkgs.nixlore.dev>
In-Reply-To: <393444@nixpkgs.nixlore.dev>
References: <393444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393444#issuecomment-2762522297
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```patch
diff --git c/pkgs/tools/package-management/lix/common-lix.nix i/pkgs/tools/package-management/lix/common-lix.nix
index 1c2de6f80c3d..6f819fb734ef 100644
--- c/pkgs/tools/package-management/lix/common-lix.nix
+++ i/pkgs/tools/package-management/lix/common-lix.nix
@@ -43,6 +43,7 @@ assert lib.assertMsg (
   libarchive,
   libcpuid,
   libsodium,
+  llvmPackages,
   lowdown,
   lowdown-unsandboxed,
   lsof,
@@ -139,7 +140,6 @@ stdenv.mkDerivation (finalAttrs: {
       ninja
       cmake
       python3
-      capnproto
       # Required for libstd++ assertions that leaks inside of the final binary.
       removeReferencesTo
 
@@ -184,6 +184,10 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals hasExternalLixDoc [ lix-doc ]
     ++ lib.optionals (!isLegacyParser) [ pegtl ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security ]
+    # NOTE(Raito): I'd have expected that the LLVM packaging would inject the
+    # libunwind library path directly in the wrappers, but it does inject
+    # -lunwind without injecting the library path...
+    ++ lib.optionals stdenv.hostPlatform.isStatic [ llvmPackages.libunwind ]
     ++ lib.optionals (stdenv.hostPlatform.isx86_64) [ libcpuid ]
     ++ lib.optionals withLibseccomp [ libseccomp ]
     ++ lib.optionals withAWS [ aws-sdk-cpp ];
diff --git c/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix i/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
index f80353d1754f..d3be7a626d97 100644
--- c/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
+++ i/pkgs/tools/package-management/lix/common-nix-eval-jobs.nix
@@ -17,7 +17,7 @@
   pkg-config,
   ninja,
   cmake,
-  clang-tools,
+  buildPackages,
 }:
 
 stdenv.mkDerivation {
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     ninja
     # nlohmann_json can be only discovered via cmake files
     cmake
-  ] ++ (lib.optional stdenv.cc.isClang [ clang-tools ]);
+  ] ++ (lib.optional stdenv.cc.isClang [ buildPackages.clang-tools ]);
 
   # point 'nix edit' and ofborg at the file that defines the attribute,
   # not this common file.
@@ -52,5 +52,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3;
     inherit maintainers;
     platforms = lib.platforms.unix;
+    broken = stdenv.hostPlatform.isStatic;
   };
 }
```

Will fix static builds for Lix.

Few problems remain:

- n-e-j static builds are still failed, I marked them as broken in the meantime, n-e-j is best-effort for cross etc.
- static builds have the wrong runtime dependency set (not a big deal to some extent) due to the fact that `stdenv.cc.cc.stdenv.cc.cc` is the wrong computation, I fear this is also true for cross compilation scenarios. I need to access `targetPackages.stdenv.cc.cc` rather, this requires more work but is not a showstopper per se.

I didn't run the full test suite again on these changes.
