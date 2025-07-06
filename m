From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] chafa: avoid with lib;
Date: Sun, 06 Jul 2025 13:02:20 +0000
Message-ID: <422935.patch.6b0bce2061cb@nixpkgs.nixlore.dev>
In-Reply-To: <422935@nixpkgs.nixlore.dev>
References: <422935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422935/commits/6b0bce2061cb261d32e25d694a4ecbd7a7902aff
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 84ed3ffdce6de17ae7f89fbeb505ad4782140415)
---
 pkgs/by-name/ch/chafa/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ch/chafa/package.nix b/pkgs/by-name/ch/chafa/package.nix
index 326afa37a5db..ccd373d6d867 100644
--- a/pkgs/by-name/ch/chafa/package.nix
+++ b/pkgs/by-name/ch/chafa/package.nix
@@ -72,12 +72,12 @@ stdenv.mkDerivation rec {
     installShellCompletion --cmd chafa tools/completions/zsh-completion.zsh
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Terminal graphics for the 21st century";
     homepage = "https://hpjansson.org/chafa/";
-    license = licenses.lgpl3Plus;
-    platforms = platforms.all;
-    maintainers = with maintainers; [
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
       mog
       prince213
     ];
