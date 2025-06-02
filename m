From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] graphene: fix static
Date: Mon, 02 Jun 2025 10:46:40 +0000
Message-ID: <413199.patch.ab1d36767120@nixpkgs.nixlore.dev>
In-Reply-To: <413199@nixpkgs.nixlore.dev>
References: <413199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413199/commits/ab1d36767120bd984b09dd6c263aafaf6f326677
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meson doesn't support gtk-doc for static builds.

Link: https://github.com/mesonbuild/meson/pull/14257
---
 pkgs/by-name/gr/graphene/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/graphene/package.nix b/pkgs/by-name/gr/graphene/package.nix
index 534c8d24fb9b..0cdf6d7c83ab 100644
--- a/pkgs/by-name/gr/graphene/package.nix
+++ b/pkgs/by-name/gr/graphene/package.nix
@@ -13,8 +13,11 @@
   nixosTests,
   glib,
   withDocumentation ?
-    stdenv.buildPlatform.canExecute stdenv.hostPlatform
-    || stdenv.hostPlatform.emulatorAvailable buildPackages,
+    (
+      stdenv.buildPlatform.canExecute stdenv.hostPlatform
+      || stdenv.hostPlatform.emulatorAvailable buildPackages
+    )
+    && !stdenv.hostPlatform.isStatic,
   gtk-doc,
   docbook_xsl,
   docbook_xml_dtd_43,
