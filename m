From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] doc/option-types: Move attrTag to Sum types, remove redundant paragraph
Date: Sun, 28 Jan 2024 15:40:02 +0000
Message-ID: <284551.patch.1ad30772ea4f@nixpkgs.nixlore.dev>
In-Reply-To: <284551@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551/commits/1ad30772ea4feca0b597446e102fb323c89c41a0
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/development/option-types.section.md | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index 8dde0aba4b2b..f8b25d90088d 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -307,7 +307,11 @@ Nix does not have a built-in syntax for this pairing of a label and a type or va
 
 If the built-in Nix value types provide enough distinction, you simplify your syntax with a [union type](#sec-option-types-unions) instead.
 
+`types.attrTag` *`{ attr1 = t1; attr2 = t2; ... }`*
 
+:   An attribute set containing one attribute, whose name must be picked from
+    the attribute set (`attr1`, etc) and whose value must be of the accompanying
+    type.
 
 
 ## Composed types {#sec-option-types-composed}
@@ -365,16 +369,6 @@ Composed types are types that take a type as parameter. `listOf
     the line `The option <option path> is defined multiple times.` and before
     a list of definition locations.
 
-`types.attrTag` *`{ attr1 = t1; attr2 = t2; ... }`*
-
-:   An attribute set containing one attribute, whose name must be picked from
-    the attribute set (`attr1`, etc) and whose value must be of the accompanying
-    type.
-
-    This is one possible representation of what may be called a _tagged union_ or _sum type_.
-    `attrTag` can be thought of as an extension of *`enum`* where the permissible items
-    are attribute names, and each item is paired with a value of a specific type.
-
 `types.coercedTo` *`from f to`*
 
 :   Type *`to`* or type *`from`* which will be coerced to type *`to`* using
