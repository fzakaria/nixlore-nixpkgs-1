From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] trilium-next-desktop: fix Darwin build
Date: Thu, 23 Jan 2025 11:40:05 +0000
Message-ID: <376083.patch.5ceb97ecbbe1@nixpkgs.nixlore.dev>
In-Reply-To: <376083@nixpkgs.nixlore.dev>
References: <376083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376083/commits/5ceb97ecbbe1cbb01b1db9b147aabdf6f2fc9f85
X-GitHub-Login: ascyii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e6cf3e6db33f131e7caba1c4d5d489c65f2cfcae)
---
 pkgs/by-name/tr/trilium-next-desktop/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trilium-next-desktop/package.nix b/pkgs/by-name/tr/trilium-next-desktop/package.nix
index 50ae15afeabd..91663165f311 100644
--- a/pkgs/by-name/tr/trilium-next-desktop/package.nix
+++ b/pkgs/by-name/tr/trilium-next-desktop/package.nix
@@ -115,12 +115,16 @@ let
   darwin = stdenv.mkDerivation {
     inherit pname version meta;
 
-    src = fetchzip darwinSource;
+    src = fetchurl darwinSource;
+
+    nativeBuildInputs = [
+      unzip
+    ];
 
     installPhase = ''
       runHook preInstall
-      mkdir -p $out/Applications
-      cp -r *.app $out/Applications
+      mkdir -p "$out/Applications/TriliumNext Notes.app"
+      cp -r * "$out/Applications/TriliumNext Notes.app/"
       runHook postInstall
     '';
   };
