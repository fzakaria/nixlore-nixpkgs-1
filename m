From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] doc: add arguments for toKeyValue
Date: Fri, 17 May 2024 09:36:29 +0000
Message-ID: <312407.patch.793ed729f2cf@nixpkgs.nixlore.dev>
In-Reply-To: <312407@nixpkgs.nixlore.dev>
References: <312407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312407/commits/793ed729f2cfe0e387e1237d6aacd8770ce16509
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/generators.nix | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/lib/generators.nix b/lib/generators.nix
index 36891f9caedf..4317e49c2538 100644
--- a/lib/generators.nix
+++ b/lib/generators.nix
@@ -155,8 +155,20 @@ in rec {
 
   /**
     Generate a key-value-style config file from an attrset.
-    *
-    * mkKeyValue is the same as in toINI.
+
+    # Inputs
+
+    Structured function argument
+
+    : mkKeyValue (optional, default: `mkKeyValueDefault {} "="`)
+      : format a setting line from key and value
+
+    : listsAsDuplicateKeys (optional, default: `false`)
+      : allow lists as values for duplicate keys
+
+    : indent (optional, default: `""`)
+      : Initial indentation level
+
   */
   toKeyValue = {
     mkKeyValue ? mkKeyValueDefault {} "=",
