From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-next-desktop: fix Darwin build
Date: Thu, 16 Jan 2025 19:16:02 +0000
Message-ID: <374364.patch.e6cf3e6db33f@nixpkgs.nixlore.dev>
In-Reply-To: <374364@nixpkgs.nixlore.dev>
References: <374364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374364/commits/e6cf3e6db33f131e7caba1c4d5d489c65f2cfcae
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
