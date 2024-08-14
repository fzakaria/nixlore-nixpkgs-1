From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] initial documentation draft
Date: Wed, 14 Aug 2024 17:55:25 +0000
Message-ID: <334680.patch.0692c8b6caa0@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680/commits/0692c8b6caa0698b574b56682ce96fb25ce003fd
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/freeform-modules.section.md   | 43 +++++++++++++
 .../development/option-types.section.md       | 64 ++++++++++++++++++-
 2 files changed, 105 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/development/freeform-modules.section.md b/nixos/doc/manual/development/freeform-modules.section.md
index 17c37dae7e51..e9f2f3175268 100644
--- a/nixos/doc/manual/development/freeform-modules.section.md
+++ b/nixos/doc/manual/development/freeform-modules.section.md
@@ -1,5 +1,7 @@
 # Freeform modules {#sec-freeform-modules}
 
+<!-- TODO: Consider re-writing this doc to favor `types.record` over `types.submodule` -->
+
 Freeform modules allow you to define values for option paths that have
 not been declared explicitly. This can be used to add attribute-specific
 types to what would otherwise have to be `attrsOf` options in order to
@@ -12,6 +14,47 @@ into the resulting `config` set. Since this feature nullifies name
 checking for entire option trees, it is only recommended for use in
 submodules.
 
+<!-- TODO: Link to more details on the record and submodule types -->
+
+Wildcard records can also be used to achieve the same thing, and may be
+preferred in many scenarios due to their improved performance when
+compared to submodules and also the ability to declare "optional" fields.
+
+Wildcards records are used by simply passing `wildcard = types.anything`
+to a record type definition.
+
+::: {#ex-wildcard-record .example}
+### Wildcard record
+
+Most freeform submodules can also be represented as wildcard records.
+
+The following example is equivalent to the first submodule example:
+
+```nix
+{ lib, config, ... }: {
+
+  options.settings = lib.mkOption {
+    type = lib.types.record {
+
+      wildcard = lib.types.str;
+
+      # We want this attribute to be checked for the correct type
+      fields.port = lib.mkOption {
+        type = lib.types.port;
+        # Declaring the option also allows defining a default value
+        default = 8080;
+      };
+
+      # We could use an "optional" field, instead of supplying a default
+      optionalFields.port = lib.mkOption {
+        type = lib.types.port;
+      };
+
+    };
+  };
+}
+```
+
 ::: {#ex-freeform-module .example}
 ### Freeform submodule
 
diff --git a/nixos/doc/manual/development/option-types.section.md b/nixos/doc/manual/development/option-types.section.md
index b7b9f04acd95..332e95686040 100644
--- a/nixos/doc/manual/development/option-types.section.md
+++ b/nixos/doc/manual/development/option-types.section.md
@@ -239,9 +239,27 @@ merging is handled.
 :   A string wrapped using `lib.mkLuaInline`. Allows embedding lua expressions
     inline within generated lua. Multiple definitions cannot be merged.
 
-## Submodule types {#sec-option-types-submodule}
+## Record and module types {#sec-option-types-submodule}
 
-Submodules are detailed in [Submodule](#section-option-types-submodule).
+Records and submodules are detailed in [Record](#section-option-types-record) and [Submodule](#section-option-types-submodule) respectively.
+While submodules provide the full power of the module system, records are usually faster to evaluate and may be preferred in many scenarios.
+
+`types.record` { `fields` ? {}, `optionalFields` ? {}, `wildcard` ? null }.
+
+:   A set of sub options, represented as fields. A field can be almost
+    any option, including record or submodule type options.
+    It has parameters:
+
+    -   *`fields`* An attribute set of options that will be merged into
+        the final value.
+
+    -   *`optionalFields`* An attribute set of options that will only be
+        merged into the final value _if_ they are defined.
+
+    -   *`wildcard`* An option-type used to merge unknown field
+        definitions into the final value.
+
+        If null, definitions for unknown fields will throw an error.
 
 `types.submodule` *`o`*
 
@@ -470,6 +488,48 @@ Composed types are types that take a type as parameter. `listOf
     value of type *`to`*. Can be used to preserve backwards compatibility
     of an option if its type was changed.
 
+## Record {#section-option-types-record}
+
+<!-- TODO: Add some examples!! -->
+
+Records are a simpler alternative to [submodules](#section-option-types-submodule).
+Rather than merging fully-fledged modules, a record consists only of "field" sub-options and an optional "wildcard" type, similar to a submodule's `freeformType`.
+
+    ::: {.note}
+    Because records are not implemented using the full module system, they can usually be evaluated significantly faster than submodules.
+    :::
+
+### Record fields
+
+A record's sub-options are declared as `fields`. A field can be almost any option (restrictions listed below).
+You can also use other record or submodule options in a record's fields to implement "nested" options.
+
+#### Restrictions
+
+- Fields must be options (e.g. created using `lib.mkOption`)
+- Fields cannot have an `apply` function
+- Fields cannot be `readOnly`
+
+### Record optional fields
+
+In addition to _required_ fields, a record can contain "optional" fields. Optional fields are similar to wildcard or freeform types, in that they are only merged into the final value when defined.
+This contrasts "required" fields and submodule sub-options, which will still be merged into the final value when undefined as a stub value that throws a "used but not defined" error when read.
+
+Optional fields are a unique feature, not currently supported by submodules.
+
+### Restrictions
+- All the same restrictions for required fields apply
+- Additionally, optional fields cannot have a `default`
+
+### Record wildcard type
+
+Records can optionally be declared with a "wildcard" type, which can be used to allow definitions that do not match the explicitly declared "field" options.
+Any definition that does not match a field option will be checked against the "wildcard" type, for example you could set `wildcard = types.anything`.
+
+    ::: {.info}
+    A wildcard record with no fields can be thought of as equivialent to `types.attrsOf`!
+    :::
+
 ## Submodule {#section-option-types-submodule}
 
 `submodule` is a very powerful type that defines a set of sub-options
