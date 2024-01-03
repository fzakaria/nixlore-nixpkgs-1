From: "TrueBad0ur" <pieceofcakecupofcoffee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] Add runHook
Date: Wed, 03 Jan 2024 21:07:16 +0000
Message-ID: <278570.patch.dc25cf10d544@nixpkgs.nixlore.dev>
In-Reply-To: <278570@nixpkgs.nixlore.dev>
References: <278570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278570/commits/dc25cf10d54466c2e75626b3968062c294d50ac3
X-GitHub-Login: TrueBad0ur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rogauracore/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/ro/rogauracore/default.nix b/pkgs/by-name/ro/rogauracore/default.nix
index 8f545ecf7e3c..b19ad38204f5 100644
--- a/pkgs/by-name/ro/rogauracore/default.nix
+++ b/pkgs/by-name/ro/rogauracore/default.nix
@@ -18,17 +18,29 @@ stdenv.mkDerivation rec {
   ];
 
   configurePhase = ''
+    runHook preConfigure
+
     autoreconf -i
     ./configure
+
+    runHook postConfigure
   '';
 
   buildPhase = ''
+    runHook preBuild
+
     make
+
+    runHook postBuild
   '';
 
   installPhase = ''
+    runHook preInstall
+
     mkdir -p $out/bin
     mv rogauracore $out/bin
+
+    runHook postInstall
   '';
 
   meta = with lib; {
