From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] gnome-obfuscate: inherit pname+version
Date: Mon, 02 Jun 2025 05:03:27 +0000
Message-ID: <413131.patch.4b1f1be69a77@nixpkgs.nixlore.dev>
In-Reply-To: <413131@nixpkgs.nixlore.dev>
References: <413131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413131/commits/4b1f1be69a7782e22e4033330ef247077c1e7956
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-obfuscate/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnome-obfuscate/package.nix b/pkgs/by-name/gn/gnome-obfuscate/package.nix
index a36d7c8ad0d5..bd6fc1ec670d 100644
--- a/pkgs/by-name/gn/gnome-obfuscate/package.nix
+++ b/pkgs/by-name/gn/gnome-obfuscate/package.nix
@@ -33,8 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) src;
-    name = "${finalAttrs.pname}-${finalAttrs.version}";
+    inherit (finalAttrs) pname version src;
     hash = "sha256-Llgn+dYNKZ9Mles9f9Xor+GZoCCQ0cERkXz4MicZglY=";
   };
 
