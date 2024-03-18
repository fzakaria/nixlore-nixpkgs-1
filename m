From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] lib/modules: add mkBaseline
Date: Mon, 18 Mar 2024 18:56:42 +0000
Message-ID: <296979.patch.f2e03c7e6d58@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979/commits/f2e03c7e6d586ee45e010ab02dd9633471234b1f
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't expect this to be used much but it should exist for completeness' sake.
---
 lib/default.nix | 2 +-
 lib/modules.nix | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 4345c48f3bc4..6b810255131c 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -137,7 +137,7 @@ let
       mergeModules' mergeOptionDecls mergeDefinitions
       pushDownProperties dischargeProperties filterOverrides
       sortProperties fixupOptionType mkIf mkAssert mkMerge mkOverride
-      mkOptionDefault mkDefault mkImageMediaOverride mkForce mkVMOverride
+      mkOptionDefault mkDefault mkBaseline mkImageMediaOverride mkForce mkVMOverride
       mkFixStrictness mkOrder mkBefore mkAfter mkAliasDefinitions
       mkAliasAndWrapDefinitions fixMergeModules mkRemovedOptionModule
       mkRenamedOptionModule mkRenamedOptionModuleWith
diff --git a/lib/modules.nix b/lib/modules.nix
index d6a8a8d1c375..ca7220b858d8 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1083,6 +1083,7 @@ let
   };
   mkOptionDefault = mkOverride priorities.optionDefault;
   mkConfigDefault = mkOverride priorities.configDefault;
+  mkBaseline = mkOverride priorities.baseline;
   mkImageMediaOverride = mkOverride priorities.mediaOverride;
   mkForce = mkOverride priorities.force;
   mkVMOverride = mkOverride priorities.vmOverride;
@@ -1646,6 +1647,7 @@ private //
     mkAliasOptionModule
     mkAliasOptionModuleMD
     mkAssert
+    mkBaseline
     mkBefore
     mkChangedOptionModule
     mkConfigDefault
