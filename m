From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/18] solarus-quest-editor: remove `with lib;` from meta
Date: Tue, 27 May 2025 16:22:53 +0000
Message-ID: <411457.patch.941def2d07ca@nixpkgs.nixlore.dev>
In-Reply-To: <411457@nixpkgs.nixlore.dev>
References: <411457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411457/commits/941def2d07ca7dd96022dfa66ddfe25778b2a4c9
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/so/solarus-quest-editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solarus-quest-editor/package.nix b/pkgs/by-name/so/solarus-quest-editor/package.nix
index 315aedd47954..2a7a9a614df4 100644
--- a/pkgs/by-name/so/solarus-quest-editor/package.nix
+++ b/pkgs/by-name/so/solarus-quest-editor/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     glm
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Editor for the Zelda-like ARPG game engine, Solarus";
     mainProgram = "solarus-editor";
     longDescription = ''
@@ -78,9 +78,9 @@ stdenv.mkDerivation rec {
       Games can be created easily using the editor.
     '';
     homepage = "https://www.solarus-games.org";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3;
     maintainers = [ ];
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
   };
 
 }
