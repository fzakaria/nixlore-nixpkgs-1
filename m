From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] gnuastro: enable strictDeps and structuredAttrs
Date: Sat, 12 Dec 2026 00:16:00 +0000
Message-ID: <601095.patch.7ce9b28f44be@nixpkgs.nixlore.dev>
In-Reply-To: <601095@nixpkgs.nixlore.dev>
References: <601095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601095/commits/7ce9b28f44be737b0228ca0cae7511f384bd6f69
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuastro/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/gn/gnuastro/package.nix b/pkgs/by-name/gn/gnuastro/package.nix
index b36d019aaa13..1d7fe8c696f1 100644
--- a/pkgs/by-name/gn/gnuastro/package.nix
+++ b/pkgs/by-name/gn/gnuastro/package.nix
@@ -12,6 +12,7 @@
   libtiff,
   lzlib,
   wcslib,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,9 +24,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-xOZAHu5dgWGbgtjRimRHhRs24HVBGOv1vfrHoDGU+YE=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [ libtool ];
 
   buildInputs = [
+    bashNonInteractive # Shebangs of the astscript-* scripts
     cfitsio
     curl
     ghostscript
