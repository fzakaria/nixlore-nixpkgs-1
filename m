From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/21] expat: passthru outputBin as `bin`
Date: Fri, 20 Jun 2025 13:11:17 +0000
Message-ID: <418439.patch.5e83ceb007ac@nixpkgs.nixlore.dev>
In-Reply-To: <418439@nixpkgs.nixlore.dev>
References: <418439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418439/commits/5e83ceb007acb3c31c148e04df0b55d9173b9545
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/expat/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ex/expat/package.nix b/pkgs/by-name/ex/expat/package.nix
index e8ead2467c64..12a752cb2b23 100644
--- a/pkgs/by-name/ex/expat/package.nix
+++ b/pkgs/by-name/ex/expat/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "$"'{_IMPORT_PREFIX}' $out
   '';
 
+  passthru.bin = finalAttrs.finalPackage.${finalAttrs.outputBin}; # fix lib.getExe
   passthru.tests = {
     inherit python3;
     inherit (python3.pkgs) xmltodict;
