From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] lib/modules: keep mkDefault as an alias
Date: Mon, 18 Mar 2024 18:56:45 +0000
Message-ID: <296979.patch.75ca5935f1fa@nixpkgs.nixlore.dev>
In-Reply-To: <296979@nixpkgs.nixlore.dev>
References: <296979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296979/commits/75ca5935f1fad117a2a83c6919aba187042c8f31
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/modules.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/lib/modules.nix b/lib/modules.nix
index ca7220b858d8..18e0014faf61 100644
--- a/lib/modules.nix
+++ b/lib/modules.nix
@@ -1089,15 +1089,15 @@ let
   mkVMOverride = mkOverride priorities.vmOverride;
 
   # Legacy aliases
-  mkDefault =
-    warnIf (oldestSupportedReleaseIsAtLeast 2505)
-      "`lib.modules.mkDefault` is deprecated, please use `lib.modules.mkConfigDefault` instead."
-      mkConfigDefault;
   defaultOverridePriority =
     warnIf (oldestSupportedReleaseIsAtLeast 2505)
       "`lib.modules.defaultOverridePriority` is deprecated, please use `lib.modules.priorities.baseline` instead."
       priorities.baseline;
   defaultPriority = warnIf (oldestSupportedReleaseIsAtLeast 2305) "lib.modules.defaultPriority is deprecated, please use lib.modules.priorities.baseline instead." lib.modules.priorities.baseline;
+  # Usage of this function is extremely wide-spread. While the new name is
+  # clearer and should be preferred, there isn't any great need to force people
+  # who are used to the old name to change either.
+  mkDefault = mkConfigDefault;
 
   mkFixStrictness = warn "lib.mkFixStrictness has no effect and will be removed. It returns its argument unmodified, so you can just remove any calls." id;
 
