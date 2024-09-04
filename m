From: "Alistair Grant" <alistairgrant@fastmail.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] glamoroustoolkit: add zenity to $PATH
Date: Wed, 04 Sep 2024 13:41:15 +0000
Message-ID: <339546.patch.f4cb0dcdf706@nixpkgs.nixlore.dev>
In-Reply-To: <339546@nixpkgs.nixlore.dev>
References: <339546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339546/commits/f4cb0dcdf7064e85ac713b2af6159fe87525e698
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/glamoroustoolkit/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/tools/glamoroustoolkit/default.nix b/pkgs/development/tools/glamoroustoolkit/default.nix
index 84304cb10e99..dc057c7dc700 100644
--- a/pkgs/development/tools/glamoroustoolkit/default.nix
+++ b/pkgs/development/tools/glamoroustoolkit/default.nix
@@ -1,4 +1,5 @@
 { lib
+, pkgs
 , stdenv
 , fetchzip
 , fetchurl
@@ -85,6 +86,9 @@ preFixup = let
       webkitgtk_4_1
       stdenv.cc.cc.lib
     ];
+    binPath = lib.makeBinPath [
+      pkgs.gnome.zenity   # File selection dialog
+    ];
   in ''
     chmod +x $out/lib/*.so
     patchelf \
@@ -112,6 +116,10 @@ preFixup = let
     ln -s $out/lib/libcairo.so $out/lib/libcairo.so.2
     rm $out/lib/libgit2.so
     ln -s "${libgit2}/lib/libgit2.so" $out/lib/libgit2.so.1.1
+
+    gappsWrapperArgs+=(
+      --prefix PATH : ${binPath}
+    )
   '';
 
   meta = {
