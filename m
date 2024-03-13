From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yubico-piv-tool: add pkcs11Module passthru
Date: Wed, 13 Mar 2024 08:50:08 +0000
Message-ID: <295546.patch.d59b28e4a79d@nixpkgs.nixlore.dev>
In-Reply-To: <295546@nixpkgs.nixlore.dev>
References: <295546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295546/commits/d59b28e4a79d3946a2f18f0c1e8ee52a5934ee95
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/yubico-piv-tool/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/yubico-piv-tool/default.nix b/pkgs/tools/misc/yubico-piv-tool/default.nix
index 2b8e50a7222e..dc4dece78f8a 100644
--- a/pkgs/tools/misc/yubico-piv-tool/default.nix
+++ b/pkgs/tools/misc/yubico-piv-tool/default.nix
@@ -64,6 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       package = finalAttrs.finalPackage;
       command = "yubico-piv-tool --version";
     };
+    pkcs11Module = "${finalAttrs.finalPackage}/lib/libykcs11.so";
   };
 
   meta = with lib; {
