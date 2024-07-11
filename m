From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] budgiePlugins: use `makeScopeWithSplicing'`
Date: Thu, 11 Jul 2024 18:34:15 +0000
Message-ID: <326366.patch.5af8dac7cd0c@nixpkgs.nixlore.dev>
In-Reply-To: <326366@nixpkgs.nixlore.dev>
References: <326366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326366/commits/5af8dac7cd0c0f9b262792df53689eeb2065a8d8
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/budgie/plugins/default.nix | 20 ++++++++++++++++----
 pkgs/top-level/all-packages.nix          |  2 +-
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/pkgs/desktops/budgie/plugins/default.nix b/pkgs/desktops/budgie/plugins/default.nix
index 1958a8ef9ea2..5508e7a75a06 100644
--- a/pkgs/desktops/budgie/plugins/default.nix
+++ b/pkgs/desktops/budgie/plugins/default.nix
@@ -1,5 +1,17 @@
-{ callPackage }: {
-  budgie-analogue-clock-applet = callPackage ./budgie-analogue-clock-applet { };
-  budgie-media-player-applet = callPackage ./budgie-media-player-applet { };
-  budgie-user-indicator-redux = callPackage ./budgie-user-indicator-redux { };
+{ generateSplicesForMkScope, makeScopeWithSplicing' }:
+let
+  budgiePlugins =
+    self:
+    let
+      inherit (self) callPackage;
+    in
+    {
+      budgie-analogue-clock-applet = callPackage ./budgie-analogue-clock-applet { };
+      budgie-media-player-applet = callPackage ./budgie-media-player-applet { };
+      budgie-user-indicator-redux = callPackage ./budgie-user-indicator-redux { };
+    };
+in
+makeScopeWithSplicing' {
+  otherSplices = generateSplicesForMkScope "budgiePlugins";
+  f = budgiePlugins;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e2e62b80405..88b4e054de82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37211,7 +37211,7 @@ with pkgs;
   };
 
   budgiePackages = callPackage ../desktops/budgie { };
-  budgiePlugins = recurseIntoAttrs (callPackage ../desktops/budgie/plugins { });
+  budgiePlugins = callPackage ../desktops/budgie/plugins { };
 
   cdesktopenv = callPackage ../desktops/cdesktopenv { };
 
