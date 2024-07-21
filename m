From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quirc: Fix FTBFS on Linux
Date: Sun, 21 Jul 2024 13:46:36 +0000
Message-ID: <328915.patch.2844e6ffb1a6@nixpkgs.nixlore.dev>
In-Reply-To: <328915@nixpkgs.nixlore.dev>
References: <328915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328915/commits/2844e6ffb1a680752a0ec7d9615793f00874707f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dlbeer/quirc/commit/2c350d8aaf37246e538a2c93b2cce8c78600d2fc already includes a cp of libquirc.so, we can drop the Linux-only postInstall block.
---
 pkgs/tools/graphics/quirc/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/graphics/quirc/default.nix b/pkgs/tools/graphics/quirc/default.nix
index 938b9c37872f..b2d1e795155a 100644
--- a/pkgs/tools/graphics/quirc/default.nix
+++ b/pkgs/tools/graphics/quirc/default.nix
@@ -50,13 +50,11 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     # don't install static library
     rm $out/lib/libquirc.a
-  '' + (if stdenv.isDarwin then ''
+  '' + lib.optionalString stdenv.isDarwin ''
     # Set absolute install name to avoid the need for DYLD_LIBRARY_PATH
     dylib=$out/lib/libquirc.${finalAttrs.version}.dylib
     ${stdenv.cc.targetPrefix}install_name_tool -id "$dylib" "$dylib"
-  '' else ''
-    ln -s $out/lib/libquirc.so.* $out/lib/libquirc.so
-  '');
+  '';
 
   meta = {
     description = "Small QR code decoding library";
