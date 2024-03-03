From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] lib.showOption: Don't allocate specialIdentifiers for every call
Date: Sun, 03 Mar 2024 07:33:04 +0000
Message-ID: <292964.patch.4411b515cfc6@nixpkgs.nixlore.dev>
In-Reply-To: <292964@nixpkgs.nixlore.dev>
References: <292964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292964/commits/4411b515cfc66a9e5743ed17bc93b40a9f6b4428
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/options.nix | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/lib/options.nix b/lib/options.nix
index 0d1d90efe217..968599cf882e 100644
--- a/lib/options.nix
+++ b/lib/options.nix
@@ -426,20 +426,21 @@ rec {
        (showOption ["foo" "*" "bar"]) == "foo.*.bar"
        (showOption ["foo" "<name>" "bar"]) == "foo.<name>.bar"
   */
-  showOption = parts: let
+  showOption = let
+    # We assume that these are "special values" and not real configuration data.
+    # If it is real configuration data, it is rendered incorrectly.
+    specialIdentifiers = [
+      "<name>"          # attrsOf (submodule {})
+      "*"               # listOf (submodule {})
+      "<function body>" # functionTo
+    ];
+  in parts: let
     escapeOptionPart = part:
-      let
-        # We assume that these are "special values" and not real configuration data.
-        # If it is real configuration data, it is rendered incorrectly.
-        specialIdentifiers = [
-          "<name>"          # attrsOf (submodule {})
-          "*"               # listOf (submodule {})
-          "<function body>" # functionTo
-        ];
-      in if builtins.elem part specialIdentifiers
+       if builtins.elem part specialIdentifiers
          then part
          else lib.strings.escapeNixIdentifier part;
     in (concatStringsSep ".") (map escapeOptionPart parts);
+
   showFiles = files: concatStringsSep " and " (map (f: "`${f}'") files);
 
   showDefs = defs: concatMapStrings (def:
