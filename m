From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] papers: fix build on darwin
Date: Sat, 15 Jun 2024 17:34:23 +0000
Message-ID: <320100.patch.56fba1e91daa@nixpkgs.nixlore.dev>
In-Reply-To: <320100@nixpkgs.nixlore.dev>
References: <320100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320100/commits/56fba1e91daab6ffd01d5f600deedfb02e586519
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papers/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/pa/papers/package.nix b/pkgs/by-name/pa/papers/package.nix
index 65b0407a4c02..dcdb5e6b19f7 100644
--- a/pkgs/by-name/pa/papers/package.nix
+++ b/pkgs/by-name/pa/papers/package.nix
@@ -14,6 +14,7 @@
 , itstool
 , poppler
 , gnome
+, darwin
 , djvulibre
 , libspectre
 , libarchive
@@ -96,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
     libgxps
   ] ++ lib.optionals supportNautilus [
     gnome.nautilus
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Foundation
   ];
 
   mesonFlags = [
@@ -117,6 +120,8 @@ stdenv.mkDerivation (finalAttrs: {
       # https://gitlab.gnome.org/GNOME/Incubator/papers/-/issues/176
       --prefix PATH : "$out/bin"
     )
+  '' + lib.optionalString stdenv.isDarwin ''
+    install_name_tool -add_rpath "$out/lib" "$out/bin/papers"
   '';
 
   postFixup = ''
