From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vim-language-server: no with lib; in meta
Date: Sat, 08 Feb 2025 23:06:28 +0000
Message-ID: <380485.patch.2be98e9b3f07@nixpkgs.nixlore.dev>
In-Reply-To: <380485@nixpkgs.nixlore.dev>
References: <380485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380485/commits/2be98e9b3f07a8cb2059ccbad4acd42dbc62e6b7
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vim-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vi/vim-language-server/package.nix b/pkgs/by-name/vi/vim-language-server/package.nix
index 7e192164ffa4..f09921ec890f 100644
--- a/pkgs/by-name/vi/vim-language-server/package.nix
+++ b/pkgs/by-name/vi/vim-language-server/package.nix
@@ -37,11 +37,11 @@ stdenv.mkDerivation (finalAttrs: {
     export NODE_OPTIONS=--openssl-legacy-provider
   '';
 
-  meta = with lib; {
+  meta = {
     description = "VImScript language server, LSP for vim script";
     homepage = "https://github.com/iamcco/vim-language-server";
-    license = licenses.mit;
-    maintainers = with maintainers; [ doronbehar ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
     mainProgram = "vim-language-server";
   };
 })
