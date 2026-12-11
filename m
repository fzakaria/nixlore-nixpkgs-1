From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] gnuchess: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 20:02:38 +0000
Message-ID: <600992.patch.0cf3093ad673@nixpkgs.nixlore.dev>
In-Reply-To: <600992@nixpkgs.nixlore.dev>
References: <600992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600992/commits/0cf3093ad6733fed1b44345b7b6e9b2d679dbd94
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuchess/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gn/gnuchess/package.nix b/pkgs/by-name/gn/gnuchess/package.nix
index 361adf6fc113..9d03dae6df5f 100644
--- a/pkgs/by-name/gn/gnuchess/package.nix
+++ b/pkgs/by-name/gn/gnuchess/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  bashNonInteractive,
   flex,
   makeWrapper,
 }:
@@ -15,7 +16,11 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-Cze+wgmMKtaVt0Q+XXlE3G3IKE+NAfzDC9uU3QM8ojo=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebangs of gnuchessu and gnuchessx
     flex
   ];
   nativeBuildInputs = [ makeWrapper ];
