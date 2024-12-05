From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] mmseqs2: add passthru.tests
Date: Thu, 05 Dec 2024 10:50:29 +0000
Message-ID: <362040.patch.47799668defc@nixpkgs.nixlore.dev>
In-Reply-To: <362040@nixpkgs.nixlore.dev>
References: <362040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362040/commits/47799668defc81ae0d4f620159d606f7203a4577
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mmseqs2/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/mm/mmseqs2/package.nix b/pkgs/by-name/mm/mmseqs2/package.nix
index ea16ae7f621f..71be0aefcd91 100644
--- a/pkgs/by-name/mm/mmseqs2/package.nix
+++ b/pkgs/by-name/mm/mmseqs2/package.nix
@@ -17,6 +17,7 @@
   zlib,
   bzip2,
   pkgsStatic,
+  runCommand,
 }:
 let
   # require static library, libzstd.a
@@ -76,6 +77,14 @@ stdenv.mkDerivation (finalAttrs: {
     rm -r $out/util/
   '';
 
+  passthru.tests = {
+    example = runCommand "mmseqs2-test" { } ''
+      ${lib.getExe finalAttrs.finalPackage} createdb ${finalAttrs.src}/examples/DB.fasta targetDB > $out
+      ${lib.getExe finalAttrs.finalPackage} createindex targetDB tmp >> $out
+      ${lib.getExe finalAttrs.finalPackage} easy-search ${finalAttrs.src}/examples/QUERY.fasta targetDB alnRes.m8 tmp >> $out
+    '';
+  };
+
   meta = with lib; {
     description = "Ultra fast and sensitive sequence search and clustering suite";
     mainProgram = "mmseqs";
