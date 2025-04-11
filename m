From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] u-root: use finalAttrs
Date: Fri, 11 Apr 2025 11:06:55 +0000
Message-ID: <397910.patch.978d35f30069@nixpkgs.nixlore.dev>
In-Reply-To: <397910@nixpkgs.nixlore.dev>
References: <397910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397910/commits/978d35f30069b26b82389a3a565506dae9ce9240
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/u-/u-root/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/u-/u-root/package.nix b/pkgs/by-name/u-/u-root/package.nix
index 4275bc704f5c..df55883dd276 100644
--- a/pkgs/by-name/u-/u-root/package.nix
+++ b/pkgs/by-name/u-/u-root/package.nix
@@ -10,7 +10,7 @@
   linux_latest,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "u-root";
   version = "0.14.0-unstable-2024-09-26";
 
@@ -63,10 +63,10 @@ buildGoModule rec {
     '';
     homepage = "https://u-root.org/";
     downloadPage = "https://github.com/u-root/u-root";
-    changelog = "https://github.com/u-root/u-root/blob/${src.rev}/RELEASES";
+    changelog = "https://github.com/u-root/u-root/blob/${finalAttrs.src.rev}/RELEASES";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ katexochen ];
     mainProgram = "u-root";
     platforms = lib.platforms.linux;
   };
-}
+})
