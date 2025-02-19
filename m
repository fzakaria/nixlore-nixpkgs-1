From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] Format
Date: Wed, 19 Feb 2025 23:44:21 +0000
Message-ID: <383508.patch.0812c9a32100@nixpkgs.nixlore.dev>
In-Reply-To: <383508@nixpkgs.nixlore.dev>
References: <383508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383508/commits/0812c9a321003c924868051d2b2e1934e8880f3f
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/2_26/componentized.nix  | 8 +++++++-
 .../package-management/nix/2_26/packaging/everything.nix  | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/nix/2_26/componentized.nix b/pkgs/tools/package-management/nix/2_26/componentized.nix
index d22741427faf..6436f12253fc 100644
--- a/pkgs/tools/package-management/nix/2_26/componentized.nix
+++ b/pkgs/tools/package-management/nix/2_26/componentized.nix
@@ -25,7 +25,13 @@ let
       {
         otherSplices = generateSplicesForMkScope "nixComponents";
         f = import ./packaging/components.nix {
-          inherit lib officialRelease pkgs src stdenv;
+          inherit
+            lib
+            officialRelease
+            pkgs
+            src
+            stdenv
+            ;
         };
       };
 
diff --git a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
index 8eb5e71f59e7..317eb6166a31 100644
--- a/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
+++ b/pkgs/tools/package-management/nix/2_26/packaging/everything.nix
@@ -190,7 +190,7 @@ makeOutputs {
       This particular attribute is _not_ used for that purpose, but it has the same value, and some other expressions expect it to be present.
     */
     inherit (drv) system;
-    tests = drv.tests or {};
+    tests = drv.tests or { };
     src = patchedSrc;
   };
   outputs = {
