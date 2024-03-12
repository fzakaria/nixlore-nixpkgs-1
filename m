From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc: minor fixup
Date: Tue, 12 Mar 2024 10:51:44 +0000
Message-ID: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
In-Reply-To: <295279@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279/commits/add1d2b6e0451347a423501542432cc4037b9a11
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/make-options-doc/default.nix | 25 +++++++------------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
index 0d5c81e79f89..09a4022845e0 100644
--- a/nixos/lib/make-options-doc/default.nix
+++ b/nixos/lib/make-options-doc/default.nix
@@ -1,9 +1,11 @@
 /**
-  Generates documentation for nix modules.
+  Generates documentation for [nix modules](https://nix.dev/tutorials/module-system/module-system.html).
+
+  It uses the declared `options` to generate documentation in various formats.
 
   # Outputs
 
-  This function offers the following outputs
+  This function returns an attribute set with the following entries.
 
   ## optionsCommonMark
 
@@ -31,24 +33,12 @@
       "loc": ["fileSystems", "<name>", "options"],
       "readOnly": false,
       "type": "non-empty (list of string (with check: non-empty))"
+      "relatedPackages": "- [`pkgs.tmux`](\n    https://search.nixos.org/packages?show=tmux&sort=relevance&query=tmux\n  )\n",
     },
     ...
   }
   ```
 
-  Overall the following fields are available per option:
-
-  ```
-  declarations
-  description
-  loc
-  readOnly
-  type
-  default
-  example
-  relatedPackages
-  ```
-
   ## optionsDocBook
 
   deprecated since 23.11 and will be removed in 24.05.
@@ -57,7 +47,7 @@
 
   Documentation rendered as AsciiDoc. This is useful for e.g. man pages.
 
-  > Note: NixOS uses this to build the man-pages available via `man configuration.nix` on every NixOS machine.
+  > Note: NixOS itself uses this ouput to to build the configuration.nix man page"
 
   ## optionsNix
 
@@ -65,7 +55,6 @@
 
   # Example
 
-
   ## Example: NixOS configuration
 
   ```nix
@@ -87,7 +76,7 @@
 
   ## Example: non-NixOS modules
 
-  `lib.evalModules` can also be used to evaluate non-NixOS modules.
+  `nixosOptionsDoc` can also be used to build documentation for non-NixOS modules.
 
   ```nix
   let
