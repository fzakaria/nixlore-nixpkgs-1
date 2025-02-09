From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tailwindcss: use finalAttrs, run install hooks
Date: Sun, 09 Feb 2025 14:11:52 +0000
Message-ID: <380641.patch.a6621bdf837f@nixpkgs.nixlore.dev>
In-Reply-To: <380641@nixpkgs.nixlore.dev>
References: <380641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380641/commits/a6621bdf837f68f9d2b5c9f24d0e98fdb461ab77
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows for overriding this derivation with `postInstall` and better
supports other sorts of overriding because of referencing `finalAttrs`
instead of hard-coding the values from the initial derivation.
---
 pkgs/development/tools/tailwindcss/default.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/tools/tailwindcss/default.nix b/pkgs/development/tools/tailwindcss/default.nix
index 51e52e1a49b4..f562cabd500f 100644
--- a/pkgs/development/tools/tailwindcss/default.nix
+++ b/pkgs/development/tools/tailwindcss/default.nix
@@ -29,12 +29,12 @@ let
     }
     .${system} or throwSystem;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "tailwindcss";
   version = "3.4.17";
 
   src = fetchurl {
-    url = "https://github.com/tailwindlabs/tailwindcss/releases/download/v${version}/tailwindcss-${plat}";
+    url = "https://github.com/tailwindlabs/tailwindcss/releases/download/v${finalAttrs.version}/tailwindcss-${plat}";
     inherit hash;
   };
 
@@ -44,13 +44,15 @@ stdenv.mkDerivation rec {
   dontFixup = true;
 
   installPhase = ''
+    runHook preInstall
     mkdir -p $out/bin
-    cp ${src} $out/bin/tailwindcss
+    cp ${finalAttrs.src} $out/bin/tailwindcss
     chmod 755 $out/bin/tailwindcss
+    runHook postInstall
   '';
 
   passthru.tests.helptext = runCommand "tailwindcss-test-helptext" { } ''
-    ${tailwindcss}/bin/tailwindcss --help > $out
+    ${lib.getExe finalAttrs.finalPackage} --help > $out
   '';
   passthru.updateScript = ./update.sh;
 
@@ -63,4 +65,4 @@ stdenv.mkDerivation rec {
     mainProgram = "tailwindcss";
     platforms = platforms.darwin ++ platforms.linux;
   };
-}
+})
