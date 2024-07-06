From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/utils: introduce genJqStructuredSecretsReplacementSnippet, deprecate genJqSecretsReplacementSnippet
Date: Sat, 06 Jul 2024 04:08:13 +0000
Message-ID: <324955.patch.edad32d47011@nixpkgs.nixlore.dev>
In-Reply-To: <324955@nixpkgs.nixlore.dev>
References: <324955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324955/commits/edad32d470119e0ec8fb982784d4d2e249e6c630
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

genJqReplacementSnippet quotes the content of the secret file in the
output json file, which prevents structured secret, such as a list or
an object, from being used.

This patch is a breaking change for genJqSecretsReplacementSnippet'.
Since the function is somewhat internal, it should be fine.
---
 nixos/lib/utils.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index c1c1828a2c12..85fdadefb2c9 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -18,6 +18,7 @@ let
     isAttrs
     isDerivation
     isFloat
+    isInOldestRelease
     isInt
     isList
     isPath
@@ -30,6 +31,7 @@ let
     replaceStrings
     stringToCharacters
     types
+    warnIf
     ;
 
   inherit (lib.strings) toJSON normalizePath escapeC;
@@ -207,11 +209,17 @@ utils = rec {
          ]
        }
   */
-  genJqSecretsReplacementSnippet = genJqSecretsReplacementSnippet' "_secret";
+  genJqSecretsReplacementSnippet = warnIf (isInOldestRelease 2411)
+    "utils.genJqSecretsReplacementSnippet is deprecated since it does not support structured secrets.  Use utils.genJqStructuredSecretsReplacementSnippet instead.  If your secret is a string, do not forget to manually quote it."
+    genJqSecretsReplacementSnippet' { quote = true; } "_secret";
 
-  # Like genJqSecretsReplacementSnippet, but allows the name of the
-  # attr which identifies the secret to be changed.
-  genJqSecretsReplacementSnippet' = attr: set: output:
+  # Like genJqSecretsReplacementSnippet, but allows the secret to be any valid JSON value.
+  genJqStructuredSecretsReplacementSnippet = genJqSecretsReplacementSnippet' { } "_secret";
+
+  # Like genJqSecretsReplacementSnippet, but
+  #   - allows the name of the attr which identifies the secret to be changed
+  #   - and can optionally quote the content of the secret file.
+  genJqSecretsReplacementSnippet' = { quote ? false }: attr: set: output:
     let
       secrets = recursiveGetAttrWithJqPrefix set attr;
       stringOrDefault = str: def: if str == "" then def else str;
@@ -236,7 +244,7 @@ utils = rec {
     + escapeShellArg (stringOrDefault
           (concatStringsSep
             " | "
-            (imap1 (index: name: ''${name} = $ENV.secret${toString index}'')
+            (imap1 (index: name: ''${name} = ($ENV.secret${toString index} ${optionalString (!quote) "| fromjson"})'')
                    (attrNames secrets)))
           ".")
     + ''
