From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] types/merge: move 'configuration' of submodules into nested attribute set
Date: Thu, 20 Mar 2025 11:42:45 +0000
Message-ID: <391544.patch.cd2e5bd46c01@nixpkgs.nixlore.dev>
In-Reply-To: <391544@nixpkgs.nixlore.dev>
References: <391544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391544/commits/cd2e5bd46c016666f8cd3c00f95d692479c3027d
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/modules.sh                           | 4 ++--
 lib/tests/modules/composed-types-valueMeta.nix | 4 ++--
 lib/types.nix                                  | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
index f48f04ae985a..bbc4ee9bdfe6 100755
--- a/lib/tests/modules.sh
+++ b/lib/tests/modules.sh
@@ -768,8 +768,8 @@ checkConfigOutput '2' config.listOfResult ./types-valueMeta.nix
 
 # Check that composed types expose the 'valueMeta'
 # attrsOf submodule (also on merged options,types)
-checkConfigOutput '42' options.attrsOfModule.valueMeta.attrs.foo.options.bar.value ./composed-types-valueMeta.nix
-checkConfigOutput '42' options.mergedAttrsOfModule.valueMeta.attrs.foo.options.bar.value ./composed-types-valueMeta.nix
+checkConfigOutput '42' options.attrsOfModule.valueMeta.attrs.foo.configuration.options.bar.value ./composed-types-valueMeta.nix
+checkConfigOutput '42' options.mergedAttrsOfModule.valueMeta.attrs.foo.configuration.options.bar.value ./composed-types-valueMeta.nix
 
 # listOf submodule (also on merged options,types)
 checkConfigOutput '42' config.listResult ./composed-types-valueMeta.nix
diff --git a/lib/tests/modules/composed-types-valueMeta.nix b/lib/tests/modules/composed-types-valueMeta.nix
index b95a0c8c6112..734917f8b67d 100644
--- a/lib/tests/modules/composed-types-valueMeta.nix
+++ b/lib/tests/modules/composed-types-valueMeta.nix
@@ -64,10 +64,10 @@ in
         ];
         # Result options to expose the list module to bash as plain attribute path
         options.listResult = mkOption {
-          default = (builtins.head options.listOfModule.valueMeta.list).options.bar.value;
+          default = (builtins.head options.listOfModule.valueMeta.list).configuration.options.bar.value;
         };
         options.mergedListResult = mkOption {
-          default = (builtins.head options.mergedListOfModule.valueMeta.list).options.bar.value;
+          default = (builtins.head options.mergedListOfModule.valueMeta.list).configuration.options.bar.value;
         };
       }
     )
diff --git a/lib/types.nix b/lib/types.nix
index 6b8386089eac..6b51f9254a00 100644
--- a/lib/types.nix
+++ b/lib/types.nix
@@ -1264,7 +1264,7 @@ let
               {
                 headError = checkDefsForError check loc defs;
                 value = configuration.config;
-                valueMeta = configuration;
+                valueMeta = { inherit configuration; };
               };
           };
           emptyValue = {
