From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bluetility: refactor into a FOD
Date: Wed, 20 Dec 2023 23:14:18 +0000
Message-ID: <275737.patch.899913245d5a@nixpkgs.nixlore.dev>
In-Reply-To: <275737@nixpkgs.nixlore.dev>
References: <275737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275737/commits/899913245d5ad100e704d9ed52358ca601302698
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Avoids unpacking a new copy to the nixpkgs cache every time stdenvNoCC is touched
---
 pkgs/by-name/bl/bluetility/package.nix | 29 +++++++++-----------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/bl/bluetility/package.nix b/pkgs/by-name/bl/bluetility/package.nix
index 1188ffd2b40d..3684039cf172 100644
--- a/pkgs/by-name/bl/bluetility/package.nix
+++ b/pkgs/by-name/bl/bluetility/package.nix
@@ -1,29 +1,20 @@
 { lib
-, stdenvNoCC
-, fetchurl
-, unzip
+, fetchzip
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+fetchzip rec {
   pname = "bluetility";
   version = "1.5.1";
 
-  src = fetchurl {
-    url = "https://github.com/jnross/Bluetility/releases/download/${finalAttrs.version}/Bluetility.app.zip";
-    hash = "sha256-Batnv06nXXxvUz+DlrH1MpeL4f5kNSPDH6Iqd/UiFbw=";
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ unzip ];
-
-  installPhase = ''
-    runHook preInstall
+  url = "https://github.com/jnross/Bluetility/releases/download/${version}/Bluetility.app.zip";
+  hash = "sha256-QNZR2yYIHMlD71tA1iPCh0EsaRKvZCR+f6/ZxUMRhN8=";
 
-    mkdir -p $out/Applications
-    unzip -d $out/Applications $src
+  stripRoot = false;
 
-    runHook postInstall
+  postFetch = ''
+    shopt -s extglob
+    mkdir $out/Applications
+    mv $out/!(Applications) $out/Applications
   '';
 
   meta = with lib; {
@@ -34,4 +25,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with maintainers; [ emilytrau Enzime ];
     platforms = platforms.darwin;
   };
-})
+}
