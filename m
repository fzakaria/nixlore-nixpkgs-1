From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] eza: remove use of with lib
Date: Sat, 05 Apr 2025 08:30:00 +0000
Message-ID: <396255.patch.bd605f2feb47@nixpkgs.nixlore.dev>
In-Reply-To: <396255@nixpkgs.nixlore.dev>
References: <396255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396255/commits/bd605f2feb477f5b72d2464950436770302f83f3
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ez/eza/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ez/eza/package.nix b/pkgs/by-name/ez/eza/package.nix
index da3332090303..d9071f8290d9 100644
--- a/pkgs/by-name/ez/eza/package.nix
+++ b/pkgs/by-name/ez/eza/package.nix
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       ln -s eza $out/bin/exa
     '';
 
-  meta = with lib; {
+  meta = {
     description = "Modern, maintained replacement for ls";
     longDescription = ''
       eza is a modern replacement for ls. It uses colours for information by
@@ -71,13 +71,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://github.com/eza-community/eza";
     changelog = "https://github.com/eza-community/eza/releases/tag/v${finalAttrs.version}";
-    license = licenses.eupl12;
+    license = lib.licenses.eupl12;
     mainProgram = "eza";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       cafkafk
       _9glenda
       sigmasquadron
     ];
-    platforms = platforms.unix ++ platforms.windows;
+    platforms = with lib.platforms; unix ++ windows;
   };
 })
