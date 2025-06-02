From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] type/setWith: init documentation
Date: Mon, 02 Jun 2025 07:55:49 +0000
Message-ID: <413162.patch.f4094839d357@nixpkgs.nixlore.dev>
In-Reply-To: <413162@nixpkgs.nixlore.dev>
References: <413162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413162/commits/f4094839d357091e6618de332617dd8f03785fdf
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/option-types.section.md       | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)

diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index c0add330b72e..deed36e5b37c 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -451,6 +451,53 @@ Composed types are types that take a type as parameter. `listOf
 
       Displays the option as `foo.<id>` in the manual.
 
+`types.setWith` { *`elemType`*, *`toKey`* }
+
+:   A list of elements where all the elements are of *`elemType`* type.
+
+    **Parameters**
+
+    `elemType` (Required)
+    : Specifies the type of the values contained in the list.
+
+    `toKey` (value -> str)
+    : A function that gets the value of an element as argument and returns a string that is used for deduplication.
+      The output is produced by merging entries into a single entry using the `key` returned from this function.
+
+    **Interactions**
+
+    ```nix
+    types.setWith {
+      elemType = types.str;
+      toKey = v: v;
+    }
+    ```
+
+    Deduplicates strings by their value.
+
+    **Removing items**
+
+    ```nix
+    # One module defines
+    set = [ "foo" "bar" "bar" ]
+    # Other module defines
+    set = [ "foo" "bar" ]
+    # Another module defines
+    set = lib.types.setRemove [ "foo" ]
+    => [ "bar" ]
+    ```
+
+    **mkOverride**
+
+    Using `mkOveride` such as `mkForce` overrides all prior definitions of the set including `setRemove`
+    When using `mkForce` and `setRemove` together the `setRemove` needs to be defined inside `mkForce`
+
+    Example: `mkForce (setRemove [ "foo" ])`
+
+    **order**
+
+    Using `mkOrder` properties such as `mkBefore` or `mkAfter` is not supported.
+
 
 `types.uniq` *`t`*
 
