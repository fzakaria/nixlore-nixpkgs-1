From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freshBootstrapTools.bootstrapTools: switch to llvm-readtapi
Date: Tue, 18 Feb 2025 13:41:27 +0000
Message-ID: <383108.patch.9fdd4f3a28da@nixpkgs.nixlore.dev>
In-Reply-To: <383108@nixpkgs.nixlore.dev>
References: <383108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383108/commits/9fdd4f3a28da9c5664d8666aa8f2ad185ab23bf6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the LLVM update, it is no longer necessary to use tapi. The
library can also be dropped because a vendored version is now used with
ld64 instead of the full dylib.
---
 pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index c678d2d20f2c..1f50bcf5188a 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -22,7 +22,6 @@
   ld64,
   libffi,
   libiconv,
-  libtapi,
   libxml2,
   llvmPackages,
   ncurses,
@@ -181,11 +180,10 @@ stdenv.mkDerivation (finalAttrs: {
 
       # Copy tools needed to build the SDK
       cp -d ${getBin jq}/bin/* $out/bin
-      cp -d ${getBin libtapi}/bin/* $out/bin
+      cp -d ${getBin llvmPackages.llvm}/bin/llvm-readtapi $out/bin
 
       cp -d ${getLib jq}/lib/lib*.dylib $out/lib
       cp -d ${getLib oniguruma}/lib/lib*.dylib $out/lib
-      cp -d ${getLib libtapi}/lib/libtapi*.dylib $out/lib
 
       # copy sigtool
       cp -d ${getBin darwin.sigtool}/bin/{codesign,sigtool} $out/bin
