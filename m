From: "Eric Helgeson" <erichelgeson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netatalk4: add man pages to build
Date: Tue, 21 Jan 2025 00:31:47 +0000
Message-ID: <375412.patch.d6ac52440b52@nixpkgs.nixlore.dev>
In-Reply-To: <375412@nixpkgs.nixlore.dev>
References: <375412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375412/commits/d6ac52440b527769081e27024bb0b4e8f55e9e54
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netatalk/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ne/netatalk/package.nix b/pkgs/by-name/ne/netatalk/package.nix
index d8a06bc01513..d39fb5fe6810 100644
--- a/pkgs/by-name/ne/netatalk/package.nix
+++ b/pkgs/by-name/ne/netatalk/package.nix
@@ -22,6 +22,8 @@
   openldap,
   glib,
   dbus,
+  docbook-xsl-nons,
+  libxslt,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -56,6 +58,8 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     perl
     dbus
+    docbook-xsl-nons
+    libxslt
   ];
 
   mesonFlags = [
@@ -67,6 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     "-Dwith-lockfile-path=/run/lock/"
     "-Dwith-cracklib=true"
     "-Dwith-cracklib-path=${cracklib.out}"
+    "-Dwith-docbook-path=${docbook-xsl-nons.out}/share/xml/docbook-xsl-nons/"
   ];
 
   enableParallelBuilding = true;
