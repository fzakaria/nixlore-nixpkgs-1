From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] nixVersions.nix_2_26: Fix cross and static
Date: Tue, 08 Apr 2025 19:29:19 +0000
Message-ID: <397199.patch.d3b9a129364b@nixpkgs.nixlore.dev>
In-Reply-To: <397199@nixpkgs.nixlore.dev>
References: <397199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397199/commits/d3b9a129364b89d165b077cd9a8ae8a43a636a6b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90c1822309fe2e4e5ad734ab3ec0cec4eac3ff1e)
---
 lib/tests/nix-for-tests.nix                   | 18 +++++++++++++++-
 pkgs/tools/package-management/nix/default.nix | 21 ++++++++++++++++++-
 .../nix/vendor/2_26/componentized.nix         | 10 +++++----
 3 files changed, 43 insertions(+), 6 deletions(-)

diff --git a/lib/tests/nix-for-tests.nix b/lib/tests/nix-for-tests.nix
index 56263feea0e6..cac9400d7b7d 100644
--- a/lib/tests/nix-for-tests.nix
+++ b/lib/tests/nix-for-tests.nix
@@ -12,5 +12,21 @@
 # See also: https://github.com/NixOS/nix/issues/7582
 
 builtins.mapAttrs (
-  _: pkg: if builtins.isAttrs pkg then pkg.override { withAWS = false; } else pkg
+  attr: pkg:
+  if
+    # TODO descend in `nixComponents_*` and override `nix-store`. Also
+    # need to introduce the flag needed to do that with.
+    #
+    # This must be done before Nix 2.26 and beyond becomes the default.
+    !(builtins.elem attr [
+      "nixComponents_2_26"
+      "nix_2_26"
+      "latest"
+    ])
+    # There may-be non-package things, like functions, in there too
+    && builtins.isAttrs pkg
+  then
+    pkg.override { withAWS = false; }
+  else
+    pkg
 ) pkgs.nixVersions
diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index c18293143e5a..08a8a7d9b97c 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -6,6 +6,7 @@
   boehmgc,
   libgit2,
   callPackage,
+  generateSplicesForMkScope,
   fetchFromGitHub,
   fetchpatch,
   fetchpatch2,
@@ -230,6 +231,19 @@ let
       };
     };
 
+  # Factored out for when we have package sets for multiple versions of
+  # Nix.
+  #
+  # `nixPackages_*` would be the most regular name, analogous to
+  # `linuxPackages_*`, especially if we put other 3rd-party software in
+  # here, but `nixPackages_*` would also be *very* confusing to humans!
+  generateSplicesForNixComponents =
+    nixComponentsAttributeName:
+    generateSplicesForMkScope [
+      "nixVersions"
+      nixComponentsAttributeName
+    ];
+
 in
 lib.makeExtensible (
   self:
@@ -302,13 +316,18 @@ lib.makeExtensible (
         self_attribute_name = "nix_2_25";
       };
 
-      nix_2_26 = addTests "nix_2_26" (
+      nixComponents_2_26 = (
         callPackage ./vendor/2_26/componentized.nix {
           inherit (self.nix_2_24.meta) maintainers;
+          otherSplices = generateSplicesForNixComponents "nixComponents_2_26";
           inherit libgit2-thin-packfile;
         }
       );
 
+      # Note, this might eventually become an alias, as packages should
+      # depend on the components they need in `nixComponents_2_26`.
+      nix_2_26 = addTests "nix_2_26" self.nixComponents_2_26.nix-everything;
+
       git = common rec {
         version = "2.25.0";
         suffix = "pre20241101_${lib.substring 0 8 src.rev}";
diff --git a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
index 05eaffeccff3..5e497456b4bc 100644
--- a/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
+++ b/pkgs/tools/package-management/nix/vendor/2_26/componentized.nix
@@ -8,7 +8,7 @@
   stdenv,
   libgit2-thin-packfile,
   maintainers,
-  ...
+  otherSplices,
 }:
 let
   officialRelease = true;
@@ -25,7 +25,7 @@ let
         inherit (nixDependencies) newScope;
       }
       {
-        otherSplices = generateSplicesForMkScope "nixComponents";
+        inherit otherSplices;
         f = import ./packaging/components.nix {
           inherit
             lib
@@ -46,7 +46,9 @@ let
         inherit newScope; # layered directly on pkgs, unlike nixComponents above
       }
       {
-        otherSplices = generateSplicesForMkScope "nixDependencies";
+        # Technically this should point to the nixDependencies set only, but
+        # this is ok as long as the scopes don't intersect.
+        inherit otherSplices;
         f = import ./dependencies.nix {
           inherit pkgs;
           inherit stdenv;
@@ -54,4 +56,4 @@ let
         };
       };
 in
-(nixComponents.overrideSource src).nix-everything
+nixComponents.overrideSource src
