From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librest: fix strictDeps build
Date: Wed, 15 Jan 2025 15:56:34 +0000
Message-ID: <374092.patch.f2c733a28bdd@nixpkgs.nixlore.dev>
In-Reply-To: <374092@nixpkgs.nixlore.dev>
References: <374092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374092/commits/f2c733a28bdd51a91ca6067b19fd40112d9915f3
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/librest/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/librest/default.nix b/pkgs/development/libraries/librest/default.nix
index c932f59d0d12..4bbceccda505 100644
--- a/pkgs/development/libraries/librest/default.nix
+++ b/pkgs/development/libraries/librest/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
       pkg-config
       gobject-introspection
     ]
-    ++ lib.optionals (stdenv.hostPlatform == stdenv.buildPlatform) [
+    ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
       gtk-doc
       docbook-xsl-nons
       docbook_xml_dtd_412
@@ -45,12 +45,20 @@ stdenv.mkDerivation rec {
     libxml2
   ];
 
+  strictDeps = true;
+
   configureFlags = [
-    (lib.enableFeature (stdenv.hostPlatform == stdenv.buildPlatform) "gtk-doc")
+    (lib.enableFeature (stdenv.buildPlatform.canExecute stdenv.hostPlatform) "gtk-doc")
     # Remove when https://gitlab.gnome.org/GNOME/librest/merge_requests/2 is merged.
     "--with-ca-certificates=/etc/ssl/certs/ca-certificates.crt"
   ];
 
+  postPatch = ''
+    # pkg-config doesn't look in $PATH if strictDeps is on
+    substituteInPlace ./configure \
+      --replace-fail 'have_gtk_doc=no' "echo gtk-doc is present"
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
