From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] top-level/splice.nix: add NIXPKGS_ALWAYS_SPLICE debugging aid
Date: Wed, 25 Oct 2023 05:40:22 +0000
Message-ID: <263277.patch.185153fbb695@nixpkgs.nixlore.dev>
In-Reply-To: <263277@nixpkgs.nixlore.dev>
References: <263277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263277/commits/185153fbb695b60f95972f2823d6c17d28f74fee
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/splice.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/splice.nix b/pkgs/top-level/splice.nix
index 9ac0fe2200f9..6780600c10b4 100644
--- a/pkgs/top-level/splice.nix
+++ b/pkgs/top-level/splice.nix
@@ -14,6 +14,15 @@
 # For performance reasons, rather than uniformally splice in all cases, we only
 # do so when `pkgs` and `buildPackages` are distinct. The `actuallySplice`
 # parameter there the boolean value of that equality check.
+
+let
+  # This is for debugging only.  It significantly degrades
+  # performance.  In theory it is impure, but in practice it should
+  # not affect the result of eval unless you're going out of your
+  # way to detect that it has been set (i.e. myDrv?__spliced).
+  NIXPKGS_ALWAYS_SPLICE = builtins.getEnv("NIXPKGS_ALWAYS_SPLICE") != "";
+in
+
 lib: pkgs: actuallySplice:
 
 let
@@ -102,7 +111,9 @@ let
     , pkgsHostTarget
     , pkgsTargetTarget
     } @ args:
-    if actuallySplice then spliceReal args else pkgsHostTarget;
+    if !NIXPKGS_ALWAYS_SPLICE && actuallySplice
+    then pkgsHostTarget
+    else spliceReal args;
 
   splicedPackages = splicePackages
     {
