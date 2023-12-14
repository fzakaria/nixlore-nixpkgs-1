From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] treewide: introduce callFunction
Date: Thu, 14 Dec 2023 08:36:10 +0000
Message-ID: <274179.patch.f86c34ce148a@nixpkgs.nixlore.dev>
In-Reply-To: <274179@nixpkgs.nixlore.dev>
References: <274179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274179/commits/f86c34ce148a388d162ea28558f29894726d372b
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/customisation.nix           | 2 ++
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 255c54f130ac..cec6c6050c98 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -358,6 +358,7 @@ rec {
   makeScope = newScope: f:
     let self = f self // {
           newScope = scope: newScope (self // scope);
+          callFunction = callFunctionWith self;
           callPackage = self.newScope {};
           overrideScope = g: makeScope newScope (extends g f);
           # Remove after 24.11 is released.
@@ -433,6 +434,7 @@ rec {
       spliced = extra spliced0 // spliced0 // keep self;
       self = f self // {
         newScope = scope: newScope (spliced // scope);
+        callFunction = callFunctionWith spliced;
         callPackage = newScope spliced; # == self.newScope {};
         # N.B. the other stages of the package set spliced in are *not*
         # overridden.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7a4474b608f..5bf37af93cd2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -102,6 +102,8 @@ with pkgs;
 
   stringsWithDeps = lib.stringsWithDeps;
 
+  callFunction = lib.callFunctionWith pkgs;
+
   ### Evaluating the entire Nixpkgs naively will fail, make failure fast
   AAAAAASomeThingsFailToEvaluate = throw ''
     Please be informed that this pseudo-package is not the only part
