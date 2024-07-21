From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gtk3: add some key reverse-dependencies to passthru.tests
Date: Sun, 21 Jul 2024 16:38:19 +0000
Message-ID: <328946.patch.ea10988d6658@nixpkgs.nixlore.dev>
In-Reply-To: <328946@nixpkgs.nixlore.dev>
References: <328946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328946/commits/ea10988d6658c5b8c8cfa2b2480dad90f85047c9
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gtk/3.x.nix | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index f194dee9c9ec..85a7e0695d28 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -50,6 +50,12 @@
 , broadwaySupport ? true
 , wayland-scanner
 , testers
+
+# for passthru.tests
+, clutter
+, gtk-sharp-3_0
+, gtkmm3
+, gtkspell3
 }:
 
 let
@@ -238,7 +244,15 @@ stdenv.mkDerivation (finalAttrs: {
       attrPath = "gtk3";
       freeze = true;
     };
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    tests = {
+      inherit
+        clutter
+        gtk-sharp-3_0
+        gtkmm3
+        gtkspell3
+      ;
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    };
   };
 
   meta = with lib; {
