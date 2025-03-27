From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ldc: remove references to ldcBootstrap
Date: Thu, 27 Mar 2025 08:23:35 +0000
Message-ID: <393645.patch.ddd29f9d9f5c@nixpkgs.nixlore.dev>
In-Reply-To: <393645@nixpkgs.nixlore.dev>
References: <393645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393645/commits/ddd29f9d9f5c982cdd79f735b64718b1572775e0
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldc/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ld/ldc/package.nix b/pkgs/by-name/ld/ldc/package.nix
index 365f3cd50416..95b6ffa898a0 100644
--- a/pkgs/by-name/ld/ldc/package.nix
+++ b/pkgs/by-name/ld/ldc/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   callPackage,
   makeWrapper,
+  removeReferencesTo,
   runCommand,
   writeText,
   targetPackages,
@@ -154,6 +155,12 @@ stdenv.mkDerivation (finalAttrs: {
       --set-default CC ${targetPackages.stdenv.cc}/bin/cc
   '';
 
+  preFixup = ''
+    find $out/bin -type f -exec ${removeReferencesTo}/bin/remove-references-to -t ${ldcBootstrap} '{}' +
+  '';
+
+  disallowedReferences = [ ldcBootstrap ];
+
   meta = with lib; {
     description = "LLVM-based D compiler";
     homepage = "https://github.com/ldc-developers/ldc";
