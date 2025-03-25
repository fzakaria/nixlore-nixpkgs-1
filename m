From: "Theo Paris" <theo@tinted.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] boringssl: unstable-2024-09-20 -> 0.20250818.0
Date: Tue, 25 Mar 2025 22:44:20 +0000
Message-ID: <393230.patch.cc091a9110bf@nixpkgs.nixlore.dev>
In-Reply-To: <393230@nixpkgs.nixlore.dev>
References: <393230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393230/commits/cc091a9110bf0fa83ffc0e66ebe5e95d635da7de
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boringssl/package.nix | 43 ++++-----------------------
 1 file changed, 6 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/bo/boringssl/package.nix b/pkgs/by-name/bo/boringssl/package.nix
index 78d8f78548a3..c4fc5250faec 100644
--- a/pkgs/by-name/bo/boringssl/package.nix
+++ b/pkgs/by-name/bo/boringssl/package.nix
@@ -5,18 +5,17 @@
   cmake,
   ninja,
   perl,
-  buildGoModule,
 }:
 
 # reference: https://boringssl.googlesource.com/boringssl/+/2661/BUILDING.md
-buildGoModule {
+stdenv.mkDerivation (finalAttrs: {
   pname = "boringssl";
-  version = "unstable-2024-09-20";
+  version = "0.20250818.0";
 
   src = fetchgit {
     url = "https://boringssl.googlesource.com/boringssl";
-    rev = "718900aeb84c601523e71abbd18fd70c9e2ad884";
-    hash = "sha256-TdSObRECiGRQcgz6N2LhKvSi9yRYOZYJdK6MyfJX2Bo=";
+    tag = finalAttrs.version;
+    hash = "sha256-lykIlC0tvjtjjS/rQTeX4vK9PgI+A8EnasEC+HYspvg=";
   };
 
   nativeBuildInputs = [
@@ -25,18 +24,8 @@ buildGoModule {
     perl
   ];
 
-  vendorHash = "sha256-GlhLsPD+yp2LdqsIsfXNEaNKKlc76p0kBCyu4rlEmMg=";
-  proxyVendor = true;
-
   # hack to get both go and cmake configure phase
   # (if we use postConfigure then cmake will loop runHook postConfigure)
-  preBuild = ''
-    cmakeConfigurePhase
-  ''
-  + lib.optionalString (stdenv.buildPlatform != stdenv.hostPlatform) ''
-    export GOARCH=$(go env GOHOSTARCH)
-  '';
-
   env.NIX_CFLAGS_COMPILE = toString (
     lib.optionals stdenv.cc.isGNU [
       # Needed with GCC 12 but breaks on darwin (with clang)
@@ -44,32 +33,12 @@ buildGoModule {
     ]
   );
 
-  buildPhase = ''
-    ninjaBuildPhase
-  '';
-
   # CMAKE_OSX_ARCHITECTURES is set to x86_64 by Nix, but it confuses boringssl on aarch64-linux.
   cmakeFlags = [
     "-GNinja"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux) [ "-DCMAKE_OSX_ARCHITECTURES=" ];
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $bin/bin $dev $out/lib
-
-    mv tool/bssl $bin/bin
-
-    mv ssl/libssl.a           $out/lib
-    mv crypto/libcrypto.a     $out/lib
-    mv decrepit/libdecrepit.a $out/lib
-
-    mv ../include $dev
-
-    runHook postInstall
-  '';
-
   outputs = [
     "out"
     "bin"
@@ -85,10 +54,10 @@ buildGoModule {
       maintainers.theoparis
     ];
     license = with licenses; [
-      openssl
+      asl20
       isc
       mit
       bsd3
     ];
   };
-}
+})
