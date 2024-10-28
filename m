From: "amuckstot30" <157274630+amuckstot30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postmoogle: 0.9.21 -> 0.9.24
Date: Mon, 28 Oct 2024 16:50:14 +0000
Message-ID: <351931.patch.11159f893f25@nixpkgs.nixlore.dev>
In-Reply-To: <351931@nixpkgs.nixlore.dev>
References: <351931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351931/commits/11159f893f256e22a15f266fc4a365c2b1d0e0fb
X-GitHub-Login: amuckstot30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/postmoogle/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/po/postmoogle/package.nix b/pkgs/by-name/po/postmoogle/package.nix
index 5e6c60aba67a..25f9f6067e38 100644
--- a/pkgs/by-name/po/postmoogle/package.nix
+++ b/pkgs/by-name/po/postmoogle/package.nix
@@ -5,13 +5,13 @@
 }:
 buildGoModule rec {
   pname = "postmoogle";
-  version = "0.9.21";
+  version = "0.9.24";
 
   src = fetchFromGitHub {
     owner = "etkecc";
     repo = "postmoogle";
     rev = "refs/tags/v${version}";
-    hash = "sha256-/AuxrIvxoKb08uf4EOYXorl7vJ99KgEH9DZYLidDzI4=";
+    hash = "sha256-6KxPsg1zy8Dpo0UcgEWRmH6bI5oKJyzkZTelgk3SjoY=";
   };
 
   tags = [
@@ -21,14 +21,10 @@ buildGoModule rec {
 
   vendorHash = null;
 
-  postInstall = ''
-    mv $out/bin/cmd $out/bin/postmoogle
-  '';
-
   meta = with lib; {
     description = "Postmoogle is Matrix <-> Email bridge in a form of an SMTP server";
     homepage = "https://github.com/etkecc/postmoogle";
-    changelog = "https://github.com/etkecc/postmoogle/releases/tag/v0.9.21";
+    changelog = "https://github.com/etkecc/postmoogle/releases/tag/v${version}";
     license = licenses.agpl3Only;
     maintainers = with maintainers; [ amuckstot30 ];
     mainProgram = "postmoogle";
