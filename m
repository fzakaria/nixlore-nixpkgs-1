From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zasm: 4.4.7 -> 4.4.17
Date: Thu, 05 Jun 2025 01:44:32 +0000
Message-ID: <414109.patch.2a773a1b68b4@nixpkgs.nixlore.dev>
In-Reply-To: <414109@nixpkgs.nixlore.dev>
References: <414109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414109/commits/2a773a1b68b49d02efe02c9f0639d8aa4ffc1fd8
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/megatokio/zasm/compare/4.4.7...4.4.17
---
 pkgs/by-name/za/zasm/package.nix | 39 +++++++++++++-------------------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/pkgs/by-name/za/zasm/package.nix b/pkgs/by-name/za/zasm/package.nix
index 0eaf0992e6f6..c813b9827edc 100644
--- a/pkgs/by-name/za/zasm/package.nix
+++ b/pkgs/by-name/za/zasm/package.nix
@@ -4,24 +4,17 @@
   fetchFromGitHub,
   zlib,
 }:
-let
-  libs-src = fetchFromGitHub {
-    owner = "megatokio";
-    repo = "Libraries";
-    # 2021-02-02
-    rev = "c5cb3ed512c677db6f33e2d3539dfbb6e547030b";
-    sha256 = "sha256-GiplhZf640uScVdKL6E/fegOgtC9SE1xgBqcX86XADk=";
-  };
-in
-stdenv.mkDerivation rec {
+
+stdenv.mkDerivation (finalAttrs: {
   pname = "zasm";
-  version = "4.4.7";
+  version = "4.4.17";
 
   src = fetchFromGitHub {
     owner = "megatokio";
     repo = "zasm";
-    rev = version;
-    sha256 = "sha256-Zbno8kmzss1H2FjwzHB4U7UXxa6oDfsPV80MVVFfM68=";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-nc8hlGfix9eVTP5ZimmLKv22cdfsKRfrG70brpUh6CA=";
     postFetch = ''
       # remove folder containing files with weird names (causes the hash to turn out differently under macOS vs. Linux)
       rm -rv $out/Test
@@ -30,10 +23,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ zlib ];
 
-  configurePhase = ''
-    ln -sf ${libs-src} Libraries
-  '';
-
   makeFlags = [
     "CC=${stdenv.cc.targetPrefix}cc"
     "CXX=${stdenv.cc.targetPrefix}c++"
@@ -42,16 +31,20 @@ stdenv.mkDerivation rec {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     install -Dm755 -t $out/bin zasm
+
+    runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Z80 / 8080 / Z180 assembler (for unix-style OS)";
     mainProgram = "zasm";
     homepage = "https://k1.spdns.de/Develop/Projects/zasm/Distributions/";
-    license = licenses.bsd2;
-    maintainers = [ maintainers.turbomack ];
-    platforms = platforms.unix;
-    badPlatforms = platforms.aarch64;
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.turbomack ];
+    platforms = lib.platforms.unix;
+    badPlatforms = lib.platforms.aarch64;
   };
-}
+})
