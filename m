From: "Chris Moultrie" <821688+tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] Try upgrading all packages to qt6
Date: Sun, 22 Dec 2024 16:28:15 +0000
Message-ID: <367400.patch.5a90e910f3d0@nixpkgs.nixlore.dev>
In-Reply-To: <367400@nixpkgs.nixlore.dev>
References: <367400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367400/commits/5a90e910f3d03ed6126ad79f2086fdfe677262d1
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/qt5-packages.nix | 15 ++-------------
 pkgs/top-level/qt6-packages.nix | 15 +++++++++++++++
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/pkgs/top-level/qt5-packages.nix b/pkgs/top-level/qt5-packages.nix
index 028b1196fc96..737c1d97f368 100644
--- a/pkgs/top-level/qt5-packages.nix
+++ b/pkgs/top-level/qt5-packages.nix
@@ -44,14 +44,6 @@ makeScopeWithSplicing' {
     };
   in (lib.makeOverridable mkPlasma5 attrs);
 
-  kdeGear = let
-    mkGear = import ../applications/kde;
-    attrs = {
-      inherit libsForQt5;
-      inherit (pkgs) lib fetchurl;
-    };
-  in (lib.makeOverridable mkGear attrs);
-
   plasmaMobileGear = let
     mkPlamoGear = import ../applications/plasma-mobile;
     attrs = {
@@ -70,12 +62,9 @@ makeScopeWithSplicing' {
 
   noExtraAttrs = set: lib.attrsets.removeAttrs set [ "extend" "override" "overrideScope" "overrideDerivation" ];
 
-in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // kdeGear // mauiPackages // qt5 // {
-
-  inherit kdeFrameworks plasmaMobileGear plasma5 kdeGear mauiPackages qt5;
+in (noExtraAttrs (kdeFrameworks // plasmaMobileGear // plasma5 // plasma5.thirdParty // mauiPackages // qt5 // {
 
-  # Alias for backwards compatibility. Added 2021-05-07.
-  kdeApplications = kdeGear;
+  inherit kdeFrameworks plasmaMobileGear plasma5 mauiPackages qt5;
 
   ### LIBRARIES
 
diff --git a/pkgs/top-level/qt6-packages.nix b/pkgs/top-level/qt6-packages.nix
index 84b5ea164ffb..3b10775c7a00 100644
--- a/pkgs/top-level/qt6-packages.nix
+++ b/pkgs/top-level/qt6-packages.nix
@@ -23,9 +23,24 @@ in
 
 makeScopeWithSplicing' {
   otherSplices = generateSplicesForMkScope "qt6Packages";
+
   f = (self: let
+    libsForQt6 = self;
     inherit (self) callPackage;
     noExtraAttrs = set: lib.attrsets.removeAttrs set [ "extend" "override" "overrideScope" "overrideDerivation" ];
+
+    kdeGear = let
+      mkGear = import ../applications/kde;
+      attrs = {
+        inherit libsForQt6;
+        inherit (pkgs) lib fetchurl;
+      };
+    in (lib.makeOverridable mkGear attrs);
+
+    # Alias for backwards compatibility. Added 2021-05-07.
+    kdeApplications = kdeGear;
+
+
   in (noExtraAttrs qt6) // {
   inherit stdenv;
 
