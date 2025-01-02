From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libcifpp: add downloadCCDFile option
Date: Thu, 02 Jan 2025 14:36:53 +0000
Message-ID: <370254.patch.fd7ff4608506@nixpkgs.nixlore.dev>
In-Reply-To: <370254@nixpkgs.nixlore.dev>
References: <370254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370254/commits/fd7ff460850629a0b7df4ec6ea3f15bd18ac6b6c
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcifpp/package.nix | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcifpp/package.nix b/pkgs/by-name/li/libcifpp/package.nix
index e7ecc392a477..2f97017f513d 100644
--- a/pkgs/by-name/li/libcifpp/package.nix
+++ b/pkgs/by-name/li/libcifpp/package.nix
@@ -3,10 +3,30 @@
 , boost
 , cmake
 , fetchFromGitHub
+, fetchurl
 , eigen
 , zlib
+, downloadCCDFile ? false
 }:
 
+let
+  ccd-file = stdenv.mkDerivation (finalAttrs: {
+    pname = "ccd-file";
+    version = "20250101";
+    src = fetchurl {
+      url = "ftp://snapshots.wwpdb.org/${finalAttrs.version}/pub/pdb/data/monomers/components.cif.gz";
+      hash = "sha256-2bJpHBYaZiKF13HXKWZen6YqA4tJeBy31zu+HrlC+Fw=";
+    };
+    unpackPhase = ''
+      runHook preUnpack
+
+      mkdir -p $out/share
+      gunzip -c $src > $out/share/components.cif
+
+      runHook postUnpack
+    '';
+  });
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "libcifpp";
   version = "7.0.8";
@@ -23,10 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    # disable network access
-    "-DCIFPP_DOWNLOAD_CCD=OFF"
+    # The CCD file is huge. (> 400 MB)
+    (lib.cmakeBool "CIFPP_DOWNLOAD_CCD" downloadCCDFile)
   ];
 
+  preConfigure = lib.optionalString downloadCCDFile ''
+    cp ${ccd-file}/share/components.cif rsrc/components.cif
+  '';
+
   buildInputs = [
     boost
     eigen
