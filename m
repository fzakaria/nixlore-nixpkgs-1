From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] metabase: switch to jre from jdk11_headless
Date: Wed, 12 Mar 2025 18:45:03 +0000
Message-ID: <389311.patch.f7907c177e54@nixpkgs.nixlore.dev>
In-Reply-To: <389311@nixpkgs.nixlore.dev>
References: <389311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389311/commits/f7907c177e54006c2e80aefe7c704d233eb1bd1b
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metabase/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metabase/package.nix b/pkgs/by-name/me/metabase/package.nix
index 0ccd46c00454..6510f0dda84d 100644
--- a/pkgs/by-name/me/metabase/package.nix
+++ b/pkgs/by-name/me/metabase/package.nix
@@ -3,12 +3,12 @@
   stdenv,
   fetchurl,
   makeWrapper,
-  jdk11_headless,
+  jre_headless,
   nixosTests,
 }:
 
 let
-  jdk11 = jdk11_headless;
+  jre = jre_headless;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "metabase";
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    makeWrapper ${lib.getExe jdk11} $out/bin/metabase --add-flags "-jar $src"
+    makeWrapper ${lib.getExe jre} $out/bin/metabase --add-flags "-jar $src"
     runHook postInstall
   '';
 
