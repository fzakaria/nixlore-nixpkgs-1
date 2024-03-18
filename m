From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] tree-wide: defaultOverridePriority -> priorities.baseline
Date: Mon, 18 Mar 2024 18:56:44 +0000
Message-ID: <296979.patch.cab47f76ca17@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979/commits/cab47f76ca17b713a71641965b352e4873bd6447
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules/test-mergeAttrDefinitionsWithPrio.nix | 2 +-
 nixos/lib/testing/driver.nix                            | 2 +-
 nixos/modules/misc/nixpkgs.nix                          | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/tests/modules/test-mergeAttrDefinitionsWithPrio.nix b/lib/tests/modules/test-mergeAttrDefinitionsWithPrio.nix
index 0086ce9fda10..9cc2f44ef5a8 100644
--- a/lib/tests/modules/test-mergeAttrDefinitionsWithPrio.nix
+++ b/lib/tests/modules/test-mergeAttrDefinitionsWithPrio.nix
@@ -17,7 +17,7 @@ in
   };
   config.result =
     assert defs.default.highestPrio == (lib.mkDefault (assertLazy __curPos)).priority;
-    assert defs.regular.highestPrio == lib.modules.defaultOverridePriority;
+    assert defs.regular.highestPrio == lib.modules.priorities.baseline;
     assert defs.force.highestPrio == (lib.mkForce (assertLazy __curPos)).priority;
     true;
 }
diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
index d4f8e0f0c6e3..8048c45f5393 100644
--- a/nixos/lib/testing/driver.nix
+++ b/nixos/lib/testing/driver.nix
@@ -191,7 +191,7 @@ in
     _module.args = {
       hostPkgs =
         # Comment is in nixos/modules/misc/nixpkgs.nix
-        lib.mkOverride lib.modules.defaultOverridePriority
+        lib.mkOverride lib.modules.priorities.baseline
           config.hostPkgs.__splicedPackages;
     };
 
diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
index e1c705eef3b5..48886edc540d 100644
--- a/nixos/modules/misc/nixpkgs.nix
+++ b/nixos/modules/misc/nixpkgs.nix
@@ -356,7 +356,7 @@ in
         # which is somewhat costly for Nixpkgs. With an explicit priority, we only
         # evaluate the wrapper to find out that the priority is lower, and then we
         # don't need to evaluate `finalPkgs`.
-        lib.mkOverride lib.modules.defaultOverridePriority finalPkgs.__splicedPackages;
+        lib.mkOverride lib.modules.priorities.baseline finalPkgs.__splicedPackages;
     };
 
     assertions =
@@ -367,7 +367,7 @@ in
           # We set it with default priority and it can not be merged, so if the
           # pkgs module argument has that priority, it's from us.
           (lib.modules.mergeAttrDefinitionsWithPrio options._module.args).pkgs.highestPrio
-          == lib.modules.defaultOverridePriority
+          == lib.modules.priorities.baseline
           # Although, if nixpkgs.pkgs is set, we did forward it, but we did not construct it.
           && !opt.pkgs.isDefined;
       in
