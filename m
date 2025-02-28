From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] efibootmgr: fetch patch to allow reordering boot entries
Date: Fri, 28 Feb 2025 08:54:21 +0000
Message-ID: <385754.patch.824e88d2ec1e@nixpkgs.nixlore.dev>
In-Reply-To: <385754@nixpkgs.nixlore.dev>
References: <385754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385754/commits/824e88d2ec1e2937a7eac4a8ef0aad98096bb2ea
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f57fbfb5f4eb340b23884617cdae6436ad23fdf8)
---
 pkgs/by-name/ef/efibootmgr/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ef/efibootmgr/package.nix b/pkgs/by-name/ef/efibootmgr/package.nix
index f53ea4a6abf5..0498a0e55489 100644
--- a/pkgs/by-name/ef/efibootmgr/package.nix
+++ b/pkgs/by-name/ef/efibootmgr/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   efivar,
   nix-update-script,
   pkg-config,
@@ -21,10 +22,19 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "rhboot";
     repo = "efibootmgr";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-DYYQGALEn2+mRHgqCJsA7OQCF7xirIgQlWexZ9uoKcg=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      # https://github.com/rhboot/efibootmgr/issues/186
+      name = "efibootmgr_fix-editing-nonfinal-entry.patch";
+      url = "https://github.com/rhboot/efibootmgr/commit/3eac27c5fccf93d2d6e634d6fe2a76d06708ec6e.diff?full_index=1";
+      hash = "sha256-zXkmfW+BYv8jc/dibu0LEni06KyydVjfW/Lug0i+jUw=";
+    })
+  ];
+
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
