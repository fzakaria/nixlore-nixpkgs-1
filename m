From: "n" <twohexed@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/boot.kernelPatches: description update
Date: Mon, 24 Mar 2025 06:51:53 +0000
Message-ID: <392641.patch.3c7ae482df37@nixpkgs.nixlore.dev>
In-Reply-To: <392641@nixpkgs.nixlore.dev>
References: <392641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392641/commits/3c7ae482df3742daa9676b4df329b88b41cf3214
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can we remove the big chunk of example as isn't [formatted correctly](https://search.nixos.org/options?channel=24.11&show=boot.kernelPatches&from=0&size=50&sort=relevance&type=packages&query=kernel+parameters) on the search page and we already show it as an example
---
 nixos/modules/system/boot/kernel.nix | 27 +--------------------------
 1 file changed, 1 insertion(+), 26 deletions(-)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index d25a6e98497e..7960b8e2fb37 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -91,32 +91,7 @@ in
         ]
       '';
       description = ''
-        A list of additional patches to apply to the kernel.
-
-        Every item should be an attribute set with the following attributes:
-
-        ```nix
-        {
-          name = "foo";                 # descriptive name, required
-
-          patch = ./foo.patch;          # path or derivation that contains the patch source
-                                        # (required, but can be null if only config changes
-                                        # are needed)
-
-          extraStructuredConfig = {     # attrset of extra configuration parameters without the CONFIG_ prefix
-            FOO = lib.kernel.yes;       # (optional)
-          };                            # values should generally be lib.kernel.yes,
-                                        # lib.kernel.no or lib.kernel.module
-
-          features = {                  # attrset of extra "features" the kernel is considered to have
-            foo = true;                 # (may be checked by other NixOS modules, optional)
-          };
-
-          extraConfig = "FOO y";        # extra configuration options in string form without the CONFIG_ prefix
-                                        # (optional, multiple lines allowed to specify multiple options)
-                                        # (deprecated, use extraStructuredConfig instead)
-        }
-        ```
+        A list of additional patches to apply to the kernel. Every item should be an attribute set as shown in the example below.
 
         There's a small set of existing kernel patches in Nixpkgs, available as `pkgs.kernelPatches`,
         that follow this format and can be used directly.
