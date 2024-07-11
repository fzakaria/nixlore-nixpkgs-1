From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] budgie: use `makeScopeWithSplicing'`
Date: Thu, 11 Jul 2024 18:34:13 +0000
Message-ID: <326366.patch.de1c6be082cc@nixpkgs.nixlore.dev>
In-Reply-To: <326366@nixpkgs.nixlore.dev>
References: <326366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326366/commits/de1c6be082cca23406024bf361b7e002db539e4e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/budgie/default.nix | 38 +++++++++++++++++++-------------
 pkgs/top-level/all-packages.nix  |  2 +-
 2 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/pkgs/desktops/budgie/default.nix b/pkgs/desktops/budgie/default.nix
index 52f47d00bdeb..c96b79bf6130 100644
--- a/pkgs/desktops/budgie/default.nix
+++ b/pkgs/desktops/budgie/default.nix
@@ -1,15 +1,23 @@
-{ lib, newScope }:
-
-lib.makeScope newScope (self: let
-  inherit (self) callPackage;
-in {
-  budgie-backgrounds = callPackage ./budgie-backgrounds { };
-  budgie-control-center = callPackage ./budgie-control-center { };
-  budgie-desktop = callPackage ./budgie-desktop { };
-  budgie-desktop-view = callPackage ./budgie-desktop-view { };
-  budgie-desktop-with-plugins = callPackage ./budgie-desktop/wrapper.nix { };
-  budgie-gsettings-overrides = callPackage ./budgie-gsettings-overrides { };
-  budgie-screensaver = callPackage ./budgie-screensaver { };
-  budgie-session = callPackage ./budgie-session { };
-  magpie = callPackage ./magpie { };
-})
+{ generateSplicesForMkScope, makeScopeWithSplicing' }:
+let
+  budgiePackages =
+    self:
+    let
+      inherit (self) callPackage;
+    in
+    {
+      budgie-backgrounds = callPackage ./budgie-backgrounds { };
+      budgie-control-center = callPackage ./budgie-control-center { };
+      budgie-desktop = callPackage ./budgie-desktop { };
+      budgie-desktop-view = callPackage ./budgie-desktop-view { };
+      budgie-desktop-with-plugins = callPackage ./budgie-desktop/wrapper.nix { };
+      budgie-gsettings-overrides = callPackage ./budgie-gsettings-overrides { };
+      budgie-screensaver = callPackage ./budgie-screensaver { };
+      budgie-session = callPackage ./budgie-session { };
+      magpie = callPackage ./magpie { };
+    };
+in
+makeScopeWithSplicing' {
+  otherSplices = generateSplicesForMkScope "budgie";
+  f = budgiePackages;
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3b00aebac9d..701eb3972faa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37210,7 +37210,7 @@ with pkgs;
     appls = [ prio ];
   };
 
-  budgie = recurseIntoAttrs (callPackage ../desktops/budgie { });
+  budgie = callPackage ../desktops/budgie { };
   budgiePlugins = recurseIntoAttrs (callPackage ../desktops/budgie/plugins { });
 
   cdesktopenv = callPackage ../desktops/cdesktopenv { };
