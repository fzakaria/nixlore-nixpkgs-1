From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] live555: 2026.01.12 -> 2026.12.04 (#594100)
Date: Sat, 12 Dec 2026 12:45:27 +0000
Message-ID: <601322.patch.a21afcc7cd21@nixpkgs.nixlore.dev>
In-Reply-To: <601322@nixpkgs.nixlore.dev>
References: <601322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601322/commits/a21afcc7cd216edbe2d8e8b90ee6ef384663a03e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 6122ea8218e9f92762e085aecbbc2334e7bb69f9)
---
 pkgs/by-name/li/live555/package.nix | 22 +++++++---------------
 1 file changed, 7 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/li/live555/package.nix b/pkgs/by-name/li/live555/package.nix
index 8103a56da1d2..f57e237f974f 100644
--- a/pkgs/by-name/li/live555/package.nix
+++ b/pkgs/by-name/li/live555/package.nix
@@ -1,7 +1,6 @@
 {
   buildPackages,
   cctools,
-  fetchpatch,
   fetchurl,
   lib,
   live555,
@@ -19,7 +18,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "live555";
-  version = "2026.01.12";
+  version = "2026.12.04";
 
   src = fetchurl {
     urls = [
@@ -28,17 +27,9 @@ stdenv.mkDerivation (finalAttrs: {
       "https://download.videolan.org/contrib/live555/live.${finalAttrs.version}.tar.gz"
       "mirror://sourceforge/slackbuildsdirectlinks/live.${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-LFTC4JAGWEnQq4zHsGlC9OZt3hfyoMgK4guQfVYsk34=";
+    hash = "sha256-3jgtEnAHajtcvyeVTZkGCbVJheiH9Bd/cXIGSvqkaIg=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "0000-cflags-when-darwin.patch";
-      url = "https://github.com/rgaufman/live555/commit/16701af5486bb3a2d25a28edaab07789c8a9ce57.patch?full_index=1";
-      hash = "sha256-IDSdByBu/EBLsUTBe538rWsDwH61RJfAEhvT68Nb9rU=";
-    })
-  ];
-
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     cctools
   ];
@@ -55,10 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     "LIBRARY_LINK=${if isStatic then "$(AR) cr " else "$(CC) -o "}"
   ];
 
-  # Since NIX_CFLAGS_COMPILE affects both C and C++ toolchains, we set CXXFLAGS
-  # directly
-  env.CXXFLAGS = "-std=c++20";
-
   strictDeps = true;
 
   enableParallelBuilding = true;
@@ -70,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace config.macosx-catalina \
       --replace '/usr/lib/libssl.46.dylib' "${lib.getLib openssl}/lib/libssl.dylib" \
       --replace '/usr/lib/libcrypto.44.dylib' "${lib.getLib openssl}/lib/libcrypto.dylib"
+    # Honour CPPFLAGS/CFLAGS/CXXFLAGS on Darwin, like the Linux configs do
+    sed -i -E \
+      -e 's/^(C_FLAGS\s*=.*)$/\1 $(CPPFLAGS) $(CFLAGS)/' \
+      -e 's/^(CPLUSPLUS_FLAGS\s*=.*)$/\1 $(CPPFLAGS) $(CXXFLAGS)/' \
+      config.macosx-*
     sed -i -e 's|/bin/rm|rm|g' genMakefiles
     sed -i \
       -e 's/$(INCLUDES) -I. -O2 -DSOCKLEN_T/$(INCLUDES) -I. -O2 -I. -fPIC -DRTSPCLIENT_SYNCHRONOUS_INTERFACE=1 -DSOCKLEN_T/g' \
