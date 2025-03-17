From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] typora: 1.9.3 -> 1.10.8
Date: Mon, 17 Mar 2025 20:56:08 +0000
Message-ID: <390765.patch.c358ef5198d7@nixpkgs.nixlore.dev>
In-Reply-To: <390765@nixpkgs.nixlore.dev>
References: <390765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390765/commits/c358ef5198d77f6e75844855a41e7c8f474b4147
X-GitHub-Login: StoppingBuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d7b7026c4956969a8e08dbc2e518a6a1c5ba8c21)
---
 pkgs/by-name/ty/typora/package.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index ddc3a00d927a..af4aae8df024 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -22,10 +22,10 @@
 
 let
   pname = "typora";
-  version = "1.9.3";
+  version = "1.10.8";
   src = fetchurl {
     url = "https://download.typora.io/linux/typora_${version}_amd64.deb";
-    hash = "sha256-3rR/CvFFjRPkz27mm1Wt5hwgRUnLL7lpLFKA2moILx8=";
+    hash = "sha256-7auxTtdVafvM2fIpQVvEey1Q6eLVG3mLdjdZXcqSE/Q=";
   };
 
   typoraBase = stdenv.mkDerivation {
@@ -38,9 +38,11 @@ let
 
     installPhase = ''
       runHook preInstall
+
       mkdir -p $out/bin $out/share
       mv usr/share $out
       ln -s $out/share/typora/Typora $out/bin/Typora
+
       runHook postInstall
     '';
   };
@@ -118,17 +120,19 @@ stdenv.mkDerivation {
 
   installPhase = ''
     runHook preInstall
+
     mkdir -p $out/bin
     ln -s ${launchScript} $out/bin/typora
     ln -s ${typoraBase}/share/ $out
+
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Markdown editor, a markdown reader";
     homepage = "https://typora.io/";
-    license = licenses.unfree;
-    maintainers = with maintainers; [ npulidomateo ];
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ npulidomateo ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "typora";
   };
