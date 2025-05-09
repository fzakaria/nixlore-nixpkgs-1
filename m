From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] tests.cross.{gcc,llvm}.*: don't recurse into
Date: Fri, 09 May 2025 20:00:36 +0000
Message-ID: <405702.patch.4c96cad82499@nixpkgs.nixlore.dev>
In-Reply-To: <405702@nixpkgs.nixlore.dev>
References: <405702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405702/commits/4c96cad82499474c0957a2cb21e5c098ed5a297e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes the ci get killed by OOM
---
 pkgs/test/cross/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/test/cross/default.nix b/pkgs/test/cross/default.nix
index c12682af08c1..8035abbc2902 100644
--- a/pkgs/test/cross/default.nix
+++ b/pkgs/test/cross/default.nix
@@ -71,7 +71,7 @@ let
 
   mapMultiPlatformTest =
     crossSystemFun: test:
-    lib.recurseIntoAttrs (
+    lib.dontRecurseIntoAttrs (
       lib.mapAttrs (
         name: system:
         lib.recurseIntoAttrs (test rec {
