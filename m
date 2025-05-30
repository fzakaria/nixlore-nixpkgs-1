From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/unitOption: remove unnecessary definition filtering
Date: Fri, 30 May 2025 20:42:26 +0000
Message-ID: <412468.patch.46be72d31539@nixpkgs.nixlore.dev>
In-Reply-To: <412468@nixpkgs.nixlore.dev>
References: <412468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412468/commits/46be72d31539780a988f60b3a5f46bc3726d9bad
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/systemd-unit-options.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/nixos/lib/systemd-unit-options.nix b/nixos/lib/systemd-unit-options.nix
index 0ddae4e20198..eff78fef265d 100644
--- a/nixos/lib/systemd-unit-options.nix
+++ b/nixos/lib/systemd-unit-options.nix
@@ -15,7 +15,6 @@ let
   inherit (lib)
     any
     concatMap
-    filterOverrides
     isList
     literalExpression
     mergeEqualOption
@@ -56,13 +55,10 @@ rec {
     name = "systemd option";
     merge =
       loc: defs:
-      let
-        defs' = filterOverrides defs;
-      in
-      if any (def: isList def.value) defs' then
-        concatMap (def: toList def.value) defs'
+      if any (def: isList def.value) defs then
+        concatMap (def: toList def.value) defs
       else
-        mergeEqualOption loc defs';
+        mergeEqualOption loc defs;
   };
 
   sharedOptions = {
