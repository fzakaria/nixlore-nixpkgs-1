From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Enable aarch64-darwin platforms
Date: Wed, 22 May 2024 06:42:51 +0000
Message-ID: <313581.patch.9fea5ae86c06@nixpkgs.nixlore.dev>
In-Reply-To: <313581@nixpkgs.nixlore.dev>
References: <313581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313581/commits/9fea5ae86c06d0a733aa0a395c604a7c283c9c33
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, trilium-desktop is supported on aarch64-darwin through
Rosetta. Native support is awaiting review of my upstream PR:
https://github.com/zadam/trilium/pull/4772
---
 pkgs/applications/office/trilium/default.nix | 2 +-
 pkgs/applications/office/trilium/desktop.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
index 35b9b694c091..950dd06f090b 100644
--- a/pkgs/applications/office/trilium/default.nix
+++ b/pkgs/applications/office/trilium/default.nix
@@ -7,7 +7,7 @@ let
     license = licenses.agpl3Plus;
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ fliegendewurst eliandoran ];
+    maintainers = with maintainers; [ fliegendewurst eliandoran gigamonster ];
   };
 in {
 
diff --git a/pkgs/applications/office/trilium/desktop.nix b/pkgs/applications/office/trilium/desktop.nix
index 9681c5fc9b8a..dae55fbec161 100644
--- a/pkgs/applications/office/trilium/desktop.nix
+++ b/pkgs/applications/office/trilium/desktop.nix
@@ -17,7 +17,7 @@ let
 
   meta = metaCommon // {
     mainProgram = "trilium";
-    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];
   };
 
   linux = stdenv.mkDerivation rec {
