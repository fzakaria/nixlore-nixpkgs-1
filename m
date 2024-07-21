From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gtk2: add some key reverse-dependencies to passthru.tests
Date: Sun, 21 Jul 2024 16:38:18 +0000
Message-ID: <328946.patch.b086cf22abf5@nixpkgs.nixlore.dev>
In-Reply-To: <328946@nixpkgs.nixlore.dev>
References: <328946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328946/commits/b086cf22abf50b4e6752fba12ef3a4ba32ea2a19
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/2.x.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 9d9b855c9da8..f94ccd495ff2 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -27,6 +27,12 @@
 , gdktarget ? if stdenv.isDarwin then "quartz" else "x11"
 , cupsSupport ? config.gtk2.cups or stdenv.isLinux
 , xineramaSupport ? stdenv.isLinux
+
+# for passthru.tests
+, gimp
+, gtk-sharp-2_0
+, gtkmm2
+, gtkspell2
 }:
 
 let
@@ -129,7 +135,15 @@ stdenv.mkDerivation (finalAttrs: {
       $out/bin/gtk-query-immodules-2.0 $out/lib/gtk-2.0/2.10.0/immodules/*.so > $out/lib/gtk-2.0/2.10.0/immodules.cache
     ''; # workaround for bug of nix-mode for Emacs */ '';
     inherit gdktarget;
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests = {
+      inherit
+        gimp
+        gtk-sharp-2_0
+        gtkmm2
+        gtkspell2
+      ;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
   };
 
   meta = {
