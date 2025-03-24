From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixVersions.nix_2_26: Fix cross and static
Date: Mon, 24 Mar 2025 19:29:12 +0000
Message-ID: <392832.patch.e9494dd22325@nixpkgs.nixlore.dev>
In-Reply-To: <392832@nixpkgs.nixlore.dev>
References: <392832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392832/commits/e9494dd2232526279f6229d3f1ce3b6da1609cb3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix            | 7 ++++++-
 .../package-management/nix/vendor/2_26/componentized.nix | 9 ++++++---
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 373c2595074a..dd0bf98114a5 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -186,7 +186,12 @@ in lib.makeExtensible (self: ({
     self_attribute_name = "nix_2_25";
   };
 
-  nix_2_26 = addTests "nix_2_26" (callPackage ./vendor/2_26/componentized.nix { inherit (self.nix_2_24.meta) maintainers; });
+  components.nix_2_26 =
+    (callPackage ./vendor/2_26/componentized.nix {
+      inherit (self.nix_2_24.meta) maintainers;
+      selfAttributeName = "nix_2_26";
+    });
+  nix_2_26 = addTests "nix_2_26" self.components.nix_2_26.nix-everything;
 
   git = common rec {
     version = "2.25.0";
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
index fc1dcf394e3b..300702ccab49 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
@@ -7,6 +7,7 @@
   pkgs,
   stdenv,
   maintainers,
+  selfAttributeName,
   ...
 }:
 let
@@ -24,7 +25,7 @@ let
         inherit (nixDependencies) newScope;
       }
       {
-        otherSplices = generateSplicesForMkScope "nixComponents";
+        otherSplices = generateSplicesForMkScope [ "nixVersions" "components" selfAttributeName ];
         f = import ./packaging/components.nix {
           inherit
             lib
@@ -45,11 +46,13 @@ let
         inherit newScope; # layered directly on pkgs, unlike nixComponents above
       }
       {
-        otherSplices = generateSplicesForMkScope "nixDependencies";
+        # Technically this should point to the nixDependencies set only, but
+        # this is ok as long as the scopes don't intersect.
+        otherSplices = generateSplicesForMkScope ["nixVersions" "components" selfAttributeName ];
         f = import ./dependencies.nix {
           inherit pkgs;
           inherit stdenv;
         };
       };
 in
-(nixComponents.overrideSource src).nix-everything
+nixComponents.overrideSource src
