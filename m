From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] acr: split outputs
Date: Mon, 13 May 2024 22:12:02 +0000
Message-ID: <311486.patch.335cc11488ae@nixpkgs.nixlore.dev>
In-Reply-To: <311486@nixpkgs.nixlore.dev>
References: <311486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311486/commits/335cc11488aec0a2b4ecc6815ac48d71b9f1df9b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/acr/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ac/acr/package.nix b/pkgs/by-name/ac/acr/package.nix
index cfe15ac52150..df066cd7bac5 100644
--- a/pkgs/by-name/ac/acr/package.nix
+++ b/pkgs/by-name/ac/acr/package.nix
@@ -14,6 +14,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JReYgIqQISQuLPd4pUbqbKtBOXT0/YJCn9czz2VTVBs=";
   };
 
+  outputs = [ "out" "doc" "man" ];
+
   preConfigure = ''
     chmod +x ./autogen.sh && ./autogen.sh
   '';
@@ -27,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
       m4. This means that ACR is faster, smaller and easy to use.
     '';
     license = lib.licenses.gpl2Plus;
+    mainProgram = "acr";
     maintainers = with lib.maintainers; [ AndersonTorres ];
     platforms = lib.platforms.all;
   };
