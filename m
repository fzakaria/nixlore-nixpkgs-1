From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] metabase: modernize
Date: Wed, 12 Mar 2025 18:45:02 +0000
Message-ID: <389311.patch.19356993bd07@nixpkgs.nixlore.dev>
In-Reply-To: <389311@nixpkgs.nixlore.dev>
References: <389311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389311/commits/19356993bd0755a9b95a40468605270f632fbf73
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabase/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/me/metabase/package.nix b/pkgs/by-name/me/metabase/package.nix
index d6cac37c3e2d..0ccd46c00454 100644
--- a/pkgs/by-name/me/metabase/package.nix
+++ b/pkgs/by-name/me/metabase/package.nix
@@ -3,16 +3,19 @@
   stdenv,
   fetchurl,
   makeWrapper,
-  jdk11,
+  jdk11_headless,
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+let
+  jdk11 = jdk11_headless;
+in
+stdenv.mkDerivation (finalAttrs: {
   pname = "metabase";
   version = "0.52.8";
 
   src = fetchurl {
-    url = "https://downloads.metabase.com/v${version}/metabase.jar";
+    url = "https://downloads.metabase.com/v${finalAttrs.version}/metabase.jar";
     hash = "sha256-Z14BuKaSAMzlgdtqppc/3ItCxVZwE4E1EQUVMVR6JwQ=";
   };
 
@@ -22,12 +25,12 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     runHook preInstall
-    makeWrapper ${jdk11}/bin/java $out/bin/metabase --add-flags "-jar $src"
+    makeWrapper ${lib.getExe jdk11} $out/bin/metabase --add-flags "-jar $src"
     runHook postInstall
   '';
 
   meta = with lib; {
-    description = "Easy, open source way for everyone in your company to ask questions and learn from data";
+    description = "Business Intelligence and Embedded Analytics tool";
     homepage = "https://metabase.com";
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.agpl3Only;
@@ -42,4 +45,4 @@ stdenv.mkDerivation rec {
   passthru.tests = {
     inherit (nixosTests) metabase;
   };
-}
+})
