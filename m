From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] beecrypt: fix build with gcc 14
Date: Sun, 09 Mar 2025 18:14:38 +0000
Message-ID: <388495.patch.ff403b0b6eec@nixpkgs.nixlore.dev>
In-Reply-To: <388495@nixpkgs.nixlore.dev>
References: <388495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388495/commits/ff403b0b6eec0c65b605dc52e8c9e97e1e799b99
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beecrypt/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/be/beecrypt/package.nix b/pkgs/by-name/be/beecrypt/package.nix
index f38ead8ebbf0..df752b17d569 100644
--- a/pkgs/by-name/be/beecrypt/package.nix
+++ b/pkgs/by-name/be/beecrypt/package.nix
@@ -13,6 +13,11 @@ stdenv.mkDerivation rec {
     url = "mirror://sourceforge/beecrypt/beecrypt-${version}.tar.gz";
     sha256 = "0pf5k1c4nsj77jfq5ip0ra1gzx2q47xaa0s008fnn6hd11b1yvr8";
   };
+
+  postPatch = ''
+    sed -i '33i #include "beecrypt/endianness.h"' blockmode.c
+  '';
+
   buildInputs = [ m4 ];
   configureFlags = [
     "--disable-optimized"
