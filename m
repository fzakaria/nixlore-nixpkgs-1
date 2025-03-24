From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lcevcdec: fix pkg-config version data
Date: Mon, 24 Mar 2025 18:28:47 +0000
Message-ID: <392810.patch.2987a2c4c39c@nixpkgs.nixlore.dev>
In-Reply-To: <392810@nixpkgs.nixlore.dev>
References: <392810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392810/commits/2987a2c4c39c742228108ef6f627dcdb74a1e45b
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream now installs their own .pc file, which
we must patch to specify the correct version.
---
 pkgs/by-name/lc/lcevcdec/package.nix | 28 ++--------------------------
 1 file changed, 2 insertions(+), 26 deletions(-)

diff --git a/pkgs/by-name/lc/lcevcdec/package.nix b/pkgs/by-name/lc/lcevcdec/package.nix
index 174c2557a506..170ac7a22274 100644
--- a/pkgs/by-name/lc/lcevcdec/package.nix
+++ b/pkgs/by-name/lc/lcevcdec/package.nix
@@ -1,13 +1,11 @@
 {
   cmake,
-  copyPkgconfigItems,
   fetchFromGitHub,
   fmt,
   git,
   gitUpdater,
   gtest,
   lib,
-  makePkgconfigItem,
   pkg-config,
   python3,
   range-v3,
@@ -39,6 +37,8 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "args.git_version" '"${finalAttrs.version}"' \
         --replace-fail "args.git_hash" '"${finalAttrs.src.rev}"' \
         --replace-fail "args.git_date" '"1970-01-01"'
+      substituteInPlace cmake/templates/lcevc_dec.pc.in \
+        --replace-fail "@GIT_SHORT_VERSION@" "${finalAttrs.version}"
 
     ''
     + lib.optionalString (!stdenv.hostPlatform.avxSupport) ''
@@ -55,35 +55,11 @@ stdenv.mkDerivation (finalAttrs: {
     NIX_CFLAGS_COMPILE = "-Wno-error=unused-variable";
   };
 
-  pkgconfigItems = [
-    (makePkgconfigItem rec {
-      name = "lcevc_dec";
-      inherit (finalAttrs) version;
-      libs = [
-        "-L${variables.libdir}"
-        "-llcevc_dec_api"
-      ];
-      libsPrivate = [
-        "-lpthread"
-        "-llcevc_dec_core"
-      ];
-      cflags = [
-        "-I${variables.includedir}"
-      ];
-      variables = {
-        prefix = "@dev@";
-        includedir = "@includedir@";
-        libdir = "@libdir@";
-      };
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     python3
     git
     pkg-config
-    copyPkgconfigItems
   ];
 
   buildInputs = [
