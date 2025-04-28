From: "Sora Tonami" <ms0503@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glib: fix dtdsdir and schemasdir in gio-2.0 pkgconfig
Date: Mon, 28 Apr 2025 07:37:29 +0000
Message-ID: <402463.patch.904bfd07770c@nixpkgs.nixlore.dev>
In-Reply-To: <402463@nixpkgs.nixlore.dev>
References: <402463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402463/commits/904bfd07770cbab44670c56c5dfb81b4085a4a37
X-GitHub-Login: ms0503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glib/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index b473ed55a9a3..c27b1bede42d 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -306,6 +306,9 @@ stdenv.mkDerivation (finalAttrs: {
     for i in $dev/bin/*; do
       moveToOutput "share/bash-completion/completions/''${i##*/}" "$dev"
     done
+    substituteInPlace "$out/lib/pkgconfig/gio-2.0.pc" \
+      --replace '${"$"}{datadir}/glib-2.0/schemas' "$dev/share/glib-2.0/schemas" \
+      --replace '${"$"}{datadir}/glib-2.0/dtds' "$dev/share/glib-2.0/dtds"
   '';
 
   preFixup = lib.optionalString (!stdenv.hostPlatform.isStatic) ''
