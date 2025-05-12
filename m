From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] yq-go: avoid with lib;
Date: Mon, 12 May 2025 02:56:33 +0000
Message-ID: <406333.patch.9883be98d767@nixpkgs.nixlore.dev>
In-Reply-To: <406333@nixpkgs.nixlore.dev>
References: <406333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406333/commits/9883be98d767a38ad419d0bc2a47deeac9ae2472
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yq/yq-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
index d7d79d8f7f20..e36a7d0ee4d0 100644
--- a/pkgs/by-name/yq/yq-go/package.nix
+++ b/pkgs/by-name/yq/yq-go/package.nix
@@ -37,13 +37,13 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  meta = with lib; {
+  meta = {
     description = "Portable command-line YAML processor";
     homepage = "https://mikefarah.gitbook.io/yq/";
     changelog = "https://github.com/mikefarah/yq/raw/v${finalAttrs.version}/release_notes.txt";
     mainProgram = "yq";
-    license = [ licenses.mit ];
-    maintainers = with maintainers; [
+    license = [ lib.licenses.mit ];
+    maintainers = with lib.maintainers; [
       lewo
       SuperSandro2000
     ];
