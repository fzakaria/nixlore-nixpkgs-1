From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/tests/modules: remove unnecessary `warning` options from alias tests
Date: Thu, 08 May 2025 18:20:18 +0000
Message-ID: <405317.patch.59f404709c76@nixpkgs.nixlore.dev>
In-Reply-To: <405317@nixpkgs.nixlore.dev>
References: <405317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405317/commits/59f404709c76f253ead139b3aa09f2fe132f3c6e
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkRenamedOptionModule` can set the `warnings` option, if it is
declared. `mkAliasOptionModule` will never define any warnings.

In either case, it is unnecessary to declare the option if we aren't
_reading_ any warnings in the test.
---
 .../modules/alias-with-priority-can-override.nix     | 12 ------------
 lib/tests/modules/alias-with-priority.nix            | 12 ------------
 2 files changed, 24 deletions(-)

diff --git a/lib/tests/modules/alias-with-priority-can-override.nix b/lib/tests/modules/alias-with-priority-can-override.nix
index 8ddff07ac148..65648d6f862f 100644
--- a/lib/tests/modules/alias-with-priority-can-override.nix
+++ b/lib/tests/modules/alias-with-priority-can-override.nix
@@ -26,18 +26,6 @@ in
         Some descriptive text
       '';
     };
-
-    # mkAliasOptionModule sets warnings, so this has to be defined.
-    warnings = mkOption {
-      internal = true;
-      default = [ ];
-      type = types.listOf types.str;
-      example = [ "The `foo' service is deprecated and will go away soon!" ];
-      description = ''
-        This option allows modules to show warnings to users during
-        the evaluation of the system configuration.
-      '';
-    };
   };
 
   imports = [
diff --git a/lib/tests/modules/alias-with-priority.nix b/lib/tests/modules/alias-with-priority.nix
index 2958baa325ca..1158ba1144c1 100644
--- a/lib/tests/modules/alias-with-priority.nix
+++ b/lib/tests/modules/alias-with-priority.nix
@@ -26,18 +26,6 @@ in
         Some descriptive text
       '';
     };
-
-    # mkAliasOptionModule sets warnings, so this has to be defined.
-    warnings = mkOption {
-      internal = true;
-      default = [ ];
-      type = types.listOf types.str;
-      example = [ "The `foo' service is deprecated and will go away soon!" ];
-      description = ''
-        This option allows modules to show warnings to users during
-        the evaluation of the system configuration.
-      '';
-    };
   };
 
   imports = [
