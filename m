From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] lib/modules: provide deprecation notices legacy priority aliases
Date: Mon, 18 Mar 2024 18:56:41 +0000
Message-ID: <296979.patch.b0f7c4624998@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979/commits/b0f7c4624998e11de7b81f1c7c564c521610b127
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit unfortunate to have to change things again but hopefully this
iteration will last for longer.
---
 lib/modules.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index 31b6a01447ed..d6a8a8d1c375 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1088,10 +1088,15 @@ let
   mkVMOverride = mkOverride priorities.vmOverride;
 
   # Legacy aliases
-  mkDefault = mkConfigDefault;
-  defaultOverridePriority = priorities.baseline; # Deprecated! Please use priorities.baseline instead.
-
-  defaultPriority = warnIf (oldestSupportedReleaseIsAtLeast 2305) "lib.modules.defaultPriority is deprecated, please use lib.modules.defaultOverridePriority instead." defaultOverridePriority;
+  mkDefault =
+    warnIf (oldestSupportedReleaseIsAtLeast 2505)
+      "`lib.modules.mkDefault` is deprecated, please use `lib.modules.mkConfigDefault` instead."
+      mkConfigDefault;
+  defaultOverridePriority =
+    warnIf (oldestSupportedReleaseIsAtLeast 2505)
+      "`lib.modules.defaultOverridePriority` is deprecated, please use `lib.modules.priorities.baseline` instead."
+      priorities.baseline;
+  defaultPriority = warnIf (oldestSupportedReleaseIsAtLeast 2305) "lib.modules.defaultPriority is deprecated, please use lib.modules.priorities.baseline instead." lib.modules.priorities.baseline;
 
   mkFixStrictness = warn "lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls." id;
 
