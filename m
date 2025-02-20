From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] testers.testEqualArrayOrMap: move argument check from bash to Nix
Date: Thu, 20 Feb 2025 00:10:27 +0000
Message-ID: <383516.patch.85bc4c60e02e@nixpkgs.nixlore.dev>
In-Reply-To: <383516@nixpkgs.nixlore.dev>
References: <383516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383516/commits/85bc4c60e02e729733fc3d3e8667a462a0f4609b
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../testers/testEqualArrayOrMap/build-command.sh         | 9 +++------
 .../build-support/testers/testEqualArrayOrMap/tester.nix | 4 ++++
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/build-command.sh b/pkgs/build-support/testers/testEqualArrayOrMap/build-command.sh
index b1733692d1e9..3ea8300c8c72 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/build-command.sh
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/build-command.sh
@@ -2,13 +2,10 @@
 
 set -eu
 
-preScript() {
-  # If neither expectedArray nor expectedMap are declared, the test is meaningless.
-  if ! isDeclaredArray expectedArray && ! isDeclaredMap expectedMap; then
-    nixErrorLog "neither expectedArray nor expectedMap were set, so test is meaningless!"
-    exit 1
-  fi
+# NOTE: If neither expectedArray nor expectedMap are declared, the test is meaningless.
+# This precondition is checked in the Nix expression through an assert.
 
+preScript() {
   if isDeclaredArray valuesArray; then
     # shellcheck disable=SC2154
     nixLog "using valuesArray: $(declare -p valuesArray)"
diff --git a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
index 66dc8dd3f153..76df1189c726 100644
--- a/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
+++ b/pkgs/build-support/testers/testEqualArrayOrMap/tester.nix
@@ -5,6 +5,7 @@
 }:
 let
   inherit (lib) maintainers;
+  inherit (lib.asserts) assertMsg;
   inherit (lib.customisation) makeOverridable;
 
   testEqualArrayOrMap =
@@ -16,6 +17,9 @@ let
       expectedMap ? null,
       script,
     }:
+    assert assertMsg (
+      expectedArray != null || expectedMap != null
+    ) "testEqualArrayOrMap: at least one of 'expectedArray' or 'expectedMap' must be provided";
     stdenvNoCC.mkDerivation {
       __structuredAttrs = true;
       strictDeps = true;
