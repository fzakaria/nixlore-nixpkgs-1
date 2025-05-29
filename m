From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] formats.kdl: init
Date: Thu, 29 May 2025 09:59:51 +0000
Message-ID: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029/commits/e41739278171a011ae1080d0e51a573ef93e0221
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update pkgs/pkgs-lib/formats.nix

Co-authored-by: sodiboo <37938646+sodiboo@users.noreply.github.com>

Update nixos/doc/manual/development/settings-options.section.md

Co-authored-by: sodiboo <37938646+sodiboo@users.noreply.github.com>

use submoduleWith

assert version
---
 .../development/settings-options.section.md   |  63 +++++++
 pkgs/pkgs-lib/formats.nix                     | 169 ++++++++++++++++++
 pkgs/pkgs-lib/tests/formats.nix               |  80 +++++++++
 3 files changed, 312 insertions(+)

diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index 736662ad7ed9..49f612642d0b 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -364,6 +364,69 @@ have a predefined type and string generator already declared under
     and returning a set with [CDN](https://github.com/dzikoysk/cdn)-specific
     attributes `type` and `generate` as specified [below](#pkgs-formats-result).
 
+`pkgs.formats.kdl` { `version` }
+
+:   A function taking a KDL version (`version == 1 || version == 2`)
+    and returning a set with [KDL](https://kdl.dev/)-specific attributes `type`,
+    `lib` and `generate` as specified [below](#pkgs-formats-result).
+
+    `generate` produces a KDL file given a list of KDL `node`s.
+
+    `lib` is a set containing the functions `node` and `typed`, which are helper
+    functions intended to facilitate generating the required structure for pkgs.formats.kdl
+    in an ergonomic way.
+
+    Their signatures are as follows:
+
+    `node`:
+
+    ```nix
+    name: type: arguments: properties: children: { inherit name type arguments properties children; };
+    ```
+
+    `typed`:
+
+    ```nix
+    type: value: { inherit type value; };
+    ```
+
+    This allows writing the KDL node
+
+    ```kdl
+    name "arg1" (special-type)"arg2" prop=1 {
+      child
+    }
+    ```
+
+    as
+
+    ```nix
+    (node "name" null [ "arg1" (typed "special-type" "arg2") ] { prop = 1; } [
+      (node "child" null [ ] { } [ ])
+    ])
+    ```
+
+    instead of
+
+    ```nix
+    {
+      name = "name";
+      arguments = [
+        "arg1"
+        {
+          type = "special-type";
+          value = "arg2";
+        }
+      ];
+      properties = { prop = 1; };
+      children = [
+        {
+          name = "child";
+        }
+      ];
+    }
+    ```
+
 `pkgs.formats.elixirConf { elixir ? pkgs.elixir }`
 
 :   A function taking an attribute set with values
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 0836519c203d..95515769e9cb 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -44,10 +44,12 @@ let
     mkOptionType
     nonEmptyListOf
     nullOr
+    number
     oneOf
     path
     str
     submodule
+    submoduleWith
     ;
 
   # Attributes added accidentally in https://github.com/NixOS/nixpkgs/pull/335232 (2024-08-18)
@@ -988,4 +990,171 @@ optionalAttrs allowAliases aliases
     else
       throw "pkgs.formats.xml: Unknown format: ${format}";
 
+  # The KDL document language (https://kdl.dev/)
+  kdl =
+    {
+      version,
+    }:
+    assert version == 1 || version == 2;
+    {
+      type = (
+        let
+          # https://github.com/kdl-org/kdl/blob/main/SPEC.md#value
+          untypedKdlValue =
+            (nullOr (oneOf [
+              str
+              bool
+              number
+              path
+            ]))
+            // {
+              description = "KDL value";
+            };
+          kdlValue = coercedTo untypedKdlValue (value: { inherit value; }) (submoduleWith {
+            description = "submodule: { type = /* type annotation */; value = /* KDL value */; }";
+            modules = lib.toList {
+              options = {
+                type = lib.mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = ''
+                    [Type Annotation](https://github.com/kdl-org/kdl/blob/main/SPEC.md#type-annotation) of the value.
+                    Set to `null` to prevent generating a type annotation.
+                  '';
+                };
+                value = lib.mkOption {
+                  type = untypedKdlValue;
+                  description = ''
+                    The actual KDL value.
+                  '';
+                };
+              };
+            };
+          });
+          node = submoduleWith {
+            modules = lib.toList {
+              options = {
+                name = lib.mkOption {
+                  type = str;
+                  description = ''
+                    Name of [KDL node](https://github.com/kdl-org/kdl/blob/main/SPEC.md#node).
+                  '';
+                };
+                type = lib.mkOption {
+                  type = nullOr str;
+                  default = null;
+                  description = ''
+                    [Type Annotation](https://github.com/kdl-org/kdl/blob/main/SPEC.md#type-annotation) of [KDL node](https://github.com/kdl-org/kdl/blob/main/SPEC.md#node).
+                    Set to `null` to prevent generating a type annotation.
+                  '';
+                };
+                arguments = lib.mkOption {
+                  type = listOf kdlValue;
+                  default = [ ];
+                  description = ''
+                    [Arguments](https://github.com/kdl-org/kdl/blob/main/SPEC.md#argument) of [KDL node](https://github.com/kdl-org/kdl/blob/main/SPEC.md#node).
+                  '';
+                };
+                properties = lib.mkOption {
+                  type = attrsOf kdlValue;
+                  default = { };
+                  description = ''
+                    [Properties](https://github.com/kdl-org/kdl/blob/main/SPEC.md#property) of [KDL node](https://github.com/kdl-org/kdl/blob/main/SPEC.md#node).
+                  '';
+                };
+                children = lib.mkOption {
+                  type = listOf (
+                    node
+                    // {
+                      # Prevent Nix from trying to recurse into suboptions or submodules, as this leads to a stack overflow
+                      getSubOptions = prefix: { };
+                      getSubModules = null;
+                    }
+                  );
+                  default = [ ];
+                  description = ''
+                    [Children](https://github.com/kdl-org/kdl/blob/main/SPEC.md#children-block) of [KDL node](https://github.com/kdl-org/kdl/blob/main/SPEC.md#node).
+                  '';
+                };
+              };
+            };
+            description = "KDL node";
+          };
+          valueType = listOf node;
+        in
+        valueType
+      );
+
+      lib = {
+        /**
+          Helper function for generating attrsets expected by pkgs.formats.kdl
+
+          # Example
+
+          ```nix
+          let
+            settingsFormat = pkgs.formats.kdl { };
+            inherit (settingsFormat.lib) node;
+          in
+          settingsFormat.generate "sample.kdl" [
+            (node "foo" null [ ] { } [
+              (node "bar" null [ "baz" ] { a = 1; } [ ])
+            ])
+          ]
+          ```
+
+          # Arguments
+
+          name
+          : The name of the node, represented by a string
+
+          type
+          : The type annotation of the node, represented by a string, or null to avoid generating a type annotation
+
+          arguments
+          : The arguments of the node, represented as a list of KDL values
+
+          properties
+          : The properties of the node, represented as an attrset of KDL values
+
+          children
+          : The children of the node, represented as a list of nodes
+        */
+        node = name: type: arguments: properties: children: {
+          inherit
+            name
+            type
+            arguments
+            properties
+            children
+            ;
+        };
+
+        /**
+          Helper function for generating the format of a typed value as expected by pkgs.formats.kdl
+
+          type
+          : The type of the value, represented by a string
+
+          value
+          : The value itself
+        */
+        typed = type: value: { inherit type value; };
+      };
+
+      generate =
+        name: value:
+        pkgs.callPackage (
+          { runCommand, jsonkdl }:
+          runCommand name
+            {
+              nativeBuildInputs = [ jsonkdl ];
+              value = builtins.toJSON value;
+              passAsFile = [ "value" ];
+            }
+            ''
+              jsonkdl --kdl-v${builtins.toString version} "$valuePath" "$out"
+            ''
+        ) { };
+    };
 }
diff --git a/pkgs/pkgs-lib/tests/formats.nix b/pkgs/pkgs-lib/tests/formats.nix
index badde2d7b025..8594851da835 100644
--- a/pkgs/pkgs-lib/tests/formats.nix
+++ b/pkgs/pkgs-lib/tests/formats.nix
@@ -923,4 +923,84 @@ runBuildTests {
       </root>
     '';
   };
+
+  kdlAtomsV1 = shouldPass {
+    format = formats.kdl {
+      version = 1;
+    };
+    input = [
+      {
+        name = "foo";
+        type = "bar";
+        arguments = [
+          null
+          false
+          true
+          123
+          3.141
+          "foo"
+        ];
+        properties = {
+          null = null;
+          false = false;
+          true = true;
+          int = 10;
+          float = 3.141;
+          path = ./testfile;
+          str = "foo";
+        };
+        children = [
+          {
+            name = "nested";
+          }
+        ];
+      }
+    ];
+    expected = ''
+      (bar)foo null false true 123 3.141 "foo" false=false float=3.141 int=10 null=null path="${./testfile}" str="foo" true=true {
+          nested {
+          }
+      }
+    '';
+  };
+
+  kdlAtomsV2 = shouldPass {
+    format = formats.kdl {
+      version = 2;
+    };
+    input = [
+      {
+        name = "foo";
+        type = "bar";
+        arguments = [
+          null
+          false
+          true
+          123
+          3.141
+          "foo"
+        ];
+        properties = {
+          null = null;
+          false = false;
+          true = true;
+          int = 10;
+          float = 3.141;
+          path = ./testfile;
+          str = "foo";
+        };
+        children = [
+          {
+            name = "nested";
+          }
+        ];
+      }
+    ];
+    expected = ''
+      (bar)foo #null #false #true 123 3.141 foo false=#false float=3.141 int=10 null=#null path="${./testfile}" str=foo true=#true {
+          nested {
+          }
+      }
+    '';
+  };
 }
