From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dconf: fix building without emulation available
Date: Thu, 10 Oct 2024 10:42:13 +0000
Message-ID: <347710.patch.63d46aaac49a@nixpkgs.nixlore.dev>
In-Reply-To: <347710@nixpkgs.nixlore.dev>
References: <347710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347710/commits/63d46aaac49a7d439ee33a4526b3470d88c9b3b1
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, Linux → FreeBSD.
---
 pkgs/development/libraries/dconf/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/dconf/default.nix b/pkgs/development/libraries/dconf/default.nix
index 1aad769c6db2..6d56ba075f49 100644
--- a/pkgs/development/libraries/dconf/default.nix
+++ b/pkgs/development/libraries/dconf/default.nix
@@ -15,7 +15,10 @@
 , docbook-xsl-nons
 , docbook_xml_dtd_42
 , nixosTests
-, withDocs ? true
+, buildPackages
+, gobject-introspection
+, withIntrospection ? lib.meta.availableOn stdenv.hostPlatform gobject-introspection && stdenv.hostPlatform.emulatorAvailable buildPackages
+, withDocs ? withIntrospection
 }:
 
 stdenv.mkDerivation rec {
@@ -49,12 +52,14 @@ stdenv.mkDerivation rec {
     glib
     bash-completion
     dbus
+  ] ++ lib.optionals withIntrospection [
     vala
   ];
 
   mesonFlags = [
     "--sysconfdir=/etc"
-    "-Dgtk_doc=${lib.boolToString withDocs}"
+    (lib.mesonBool "gtk_doc" withDocs)
+    (lib.mesonBool "vapi" withIntrospection)
   ];
 
   nativeCheckInputs = [
