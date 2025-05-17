From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lngen: fix build with GHC >=9.8.1
Date: Sat, 17 May 2025 23:05:09 +0000
Message-ID: <408189.patch.4f64e094ff48@nixpkgs.nixlore.dev>
In-Reply-To: <408189@nixpkgs.nixlore.dev>
References: <408189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408189/commits/4f64e094ff48101590292da3c7f17af6bc1b3532
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ZHF #403336
---
 pkgs/by-name/ln/lngen/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ln/lngen/package.nix b/pkgs/by-name/ln/lngen/package.nix
index 7eb065c780b2..a66fe9326cb2 100644
--- a/pkgs/by-name/ln/lngen/package.nix
+++ b/pkgs/by-name/ln/lngen/package.nix
@@ -6,15 +6,17 @@
 
 haskellPackages.mkDerivation {
   pname = "lngen";
-  version = "unstable-2024-10-22";
+  version = "0-unstable-2024-10-22";
   src = fetchFromGitHub {
     owner = "plclub";
     repo = "lngen";
     rev = "c034c8d95264e6a5d490bc4096534ccd54f0d393";
     hash = "sha256-XzcB/mNXure6aZRmwgUWGHSEaknrbP8Onk2CisVuhiw=";
   };
+
   isLibrary = true;
   isExecutable = true;
+
   libraryHaskellDepends = with haskellPackages; [
     base
     syb
@@ -23,6 +25,12 @@ haskellPackages.mkDerivation {
     mtl
   ];
   executableHaskellDepends = with haskellPackages; [ base ];
+
+  # Fix build on GHC >=9.8.1, where using partial functions was made an error with `-Werror`
+  preBuild = ''
+    substituteInPlace lngen.cabal --replace-fail "-Werror" "-Werror -Wwarn=x-partial"
+  '';
+
   homepage = "https://github.com/plclub/lngen";
   description = "Tool for generating Locally Nameless definitions and proofs in Coq, working together with Ott";
   maintainers = with lib.maintainers; [ chen ];
