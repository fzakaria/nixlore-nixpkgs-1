From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] lib: create boolToInt
Date: Mon, 07 Oct 2024 15:17:02 +0000
Message-ID: <347110.patch.6f086a0474ba@nixpkgs.nixlore.dev>
In-Reply-To: <347110@nixpkgs.nixlore.dev>
References: <347110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347110/commits/6f086a0474ba8e0218e71f319b9638be76c2648b
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`true` brings `1`, false brings `0`.
---
 lib/default.nix |  2 +-
 lib/trivial.nix | 20 ++++++++++++++++++++
 2 files changed, 21 insertions(+), 1 deletion(-)

diff --git a/lib/default.nix b/lib/default.nix
index 4d0035945aaa..f31dda7e0bd2 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -71,7 +71,7 @@ let
     # these are the only ones that are currently not
     inherit (builtins) addErrorContext isPath trace typeOf unsafeGetAttrPos;
     inherit (self.trivial) id const pipe concat or and xor bitAnd bitOr bitXor
-      bitNot boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
+      bitNot boolToInt boolToString mergeAttrs flip mapNullable inNixShell isFloat min max
       importJSON importTOML warn warnIf warnIfNot throwIf throwIfNot checkListOfEnum
       info showWarnings nixpkgsVersion version isInOldestRelease
       mod compare splitByAndCompare seq deepSeq lessThan add sub
diff --git a/lib/trivial.nix b/lib/trivial.nix
index f0afbf609fca..8a072241b177 100644
--- a/lib/trivial.nix
+++ b/lib/trivial.nix
@@ -225,6 +225,26 @@ in {
   */
   bitNot = builtins.sub (-1);
 
+  /**
+    Convert a boolean to an integer.
+
+    This function uses the integers 0 and 1 to represent Boolean values.
+
+    # Inputs
+
+    `flag`
+
+    : 1\. Function argument
+
+    # Type
+
+    ```
+    boolToInt :: bool -> int
+    ```
+  */
+  # We explicitly invert the argument here purely as a type assertion.
+  boolToInt = flag: if (!flag) then 0 else 1;
+
   /**
     Convert a boolean to a string.
 
