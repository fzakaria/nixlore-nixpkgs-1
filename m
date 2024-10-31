From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] affine: remove with lib usage
Date: Thu, 31 Oct 2024 08:16:21 +0000
Message-ID: <352561.patch.75f7506a5186@nixpkgs.nixlore.dev>
In-Reply-To: <352561@nixpkgs.nixlore.dev>
References: <352561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352561/commits/75f7506a51866bd74523680de989f4778e783783
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/affine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/af/affine/package.nix b/pkgs/by-name/af/affine/package.nix
index edb38993c519..c7530bdd1e70 100644
--- a/pkgs/by-name/af/affine/package.nix
+++ b/pkgs/by-name/af/affine/package.nix
@@ -53,7 +53,7 @@ stdenvNoCC.mkDerivation (
         categories = [ "Utility" ];
       })
     ];
-    meta = with lib; {
+    meta = {
       description = "Workspace with fully merged docs, whiteboards and databases";
       longDescription = ''
         AFFiNE is an open-source, all-in-one workspace and an operating
@@ -63,8 +63,8 @@ stdenvNoCC.mkDerivation (
       '';
       homepage = "https://affine.pro/";
       downloadPage = "https://affine.pro/download";
-      license = licenses.mit;
-      maintainers = with maintainers; [
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
         richar
         redyf
       ];
