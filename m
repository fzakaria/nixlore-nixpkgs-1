From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/re/resnap/package.nix
Date: Wed, 14 Aug 2024 19:30:08 +0000
Message-ID: <334700.patch.e2039ee404e8@nixpkgs.nixlore.dev>
In-Reply-To: <334700@nixpkgs.nixlore.dev>
References: <334700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334700/commits/e2039ee404e89c1056f9e741c40635d23ce9aa31
X-GitHub-Login: 404Wolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Leonardo Eugênio <lelgenio@lelgenio.com>
---
 pkgs/by-name/re/resnap/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/re/resnap/package.nix b/pkgs/by-name/re/resnap/package.nix
index 9664856a30bc..a276cc4bca2a 100644
--- a/pkgs/by-name/re/resnap/package.nix
+++ b/pkgs/by-name/re/resnap/package.nix
@@ -28,14 +28,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     lz4
   ];
 
-  postFixup = ''
-    substituteInPlace $out/bin/reSnap \
-      --replace-fail "\$0" reSnap
-
-    wrapProgram $out/bin/reSnap \
-      --suffix PATH : "${lib.makeBinPath finalAttrs.runtimeInputs}"
-  '';
-
   installPhase = ''
     runHook preInstall
 
@@ -44,6 +36,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  postFixup = ''
+    substituteInPlace $out/bin/reSnap \
+      --replace-fail "\$0" reSnap
+
+    wrapProgram $out/bin/reSnap \
+      --suffix PATH : "${lib.makeBinPath finalAttrs.runtimeInputs}"
+  '';
+
   meta = {
     description = "Take screnshots of your reMarkable tablet over SSH";
     homepage = "https://github.com/cloudsftp/reSnap";
