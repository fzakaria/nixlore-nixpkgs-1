From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] formats.xenLight: init
Date: Sun, 08 Dec 2024 22:33:43 +0000
Message-ID: <363388.patch.071a737afe8f@nixpkgs.nixlore.dev>
In-Reply-To: <363388@nixpkgs.nixlore.dev>
References: <363388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363388/commits/071a737afe8f51745dd7bf3f965547b73b9d5f36
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 .../development/settings-options.section.md   |  35 ++++
 nixos/doc/manual/redirects.json               |   3 +
 pkgs/pkgs-lib/formats.nix                     | 168 ++++++++++++++++++
 3 files changed, 206 insertions(+)

diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
index 424613abbb77..44bc92e2a1b6 100644
--- a/nixos/doc/manual/development/settings-options.section.md
+++ b/nixos/doc/manual/development/settings-options.section.md
@@ -490,6 +490,41 @@ have a predefined type and string generator already declared under
 
     :   Creates PHP array that contains both indexed and associative values. For example, `lib.mkMixedArray [ "hello" "world" ] { "nix" = "is-great"; }` returns `['hello', 'world', 'nix' => 'is-great']`
 
+`pkgs.formats.xenLight { type ? "cfg" }` []{#pkgs-formats-xenLight}
+
+:   A function taking an attribute set with values and returning a set with Xen Project Hypervisor-specific attributes `type` and `generate` as specified [below](#pkgs-formats-result).
+
+:   The `generate` function produces a minified, one-line configuration file.
+
+:   It is important to note that this function may not always produce parseable `libxenlight` configuration files. While it complies with the syntax requirements as defined in the {manpage}`xl.cfg(5)` documentation, Xen has some undocumented parsing quirks regarding the order of `SPECSTRING` key-value pairs. These quirks are most notable with `DISK_SPEC_STRING`, but a workaround for such ordering issues is to simply define values for keys that require a specific order as a preformatted string instead of an attribute set.
+
+:   For instance, the following disk configuration will produce `disk=["access=ro,vdev=hdc,devtype=cdrom,format=raw,target=/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-image.iso"]`, which *should* be valid (as none of the parameters are [Positional Parameters](https://xenbits.xen.org/docs/unstable/man/xl-disk-configuration.5.html#Positional-Parameters)), but will fail, as `libxenlight` requires `format` to be the first attribute.
+    ```nix
+    {
+      disk = [
+        {
+          format = "raw";
+          vdev = "hdc";
+          access = "ro";
+          devtype = "cdrom";
+          target = "${imageFile}";
+        }
+      ];
+    }
+    ```
+    This can be resolved by using a preformatted string instead of an attribute set:
+    ```nix
+    {
+      disk = [
+        "format=raw,vdev=hdc,access=ro,devtype=cdrom,target=${imageFile}"
+      ];
+    }
+    ```
+
+    `type`
+
+    :   A variable to determine if the function is parsing `xl.cfg` (The system-wide `xl` configuration) or `xl.conf` (Per-domain definitions). Setting this variable to anything other than `cfg` or `conf` is invalid.
+
 []{#pkgs-formats-result}
 These functions all return an attribute set with these values:
 
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 4385b88e7cea..9c1a6f97696b 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -1888,6 +1888,9 @@
   "pkgs-formats-php": [
     "index.html#pkgs-formats-php"
   ],
+  "pkgs-formats-xenLight": [
+    "index.html#pkgs-formats-xenLight"
+  ],
   "pkgs-formats-result": [
     "index.html#pkgs-formats-result"
   ],
diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
index 4a81c1319463..51cd41ddcca6 100644
--- a/pkgs/pkgs-lib/formats.nix
+++ b/pkgs/pkgs-lib/formats.nix
@@ -1084,4 +1084,172 @@ optionalAttrs allowAliases aliases
 
       generate = name: value: pkgs.writeText name (lib.generators.toPlist { inherit escape; } value);
     };
+
+  # The Xen Project Hypervisor's `xl` configuration syntax.
+  # Useful for the entire Xen module and declarative VM configurations.
+  # https://xenbits.xen.org/docs/unstable/man/xl.cfg.5.html
+  # https://xenbits.xen.org/docs/unstable/man/xl.conf.5.html
+  xenLight =
+    {
+      type ? "cfg",
+    }:
+    assert lib.assertOneOf "pkgs.formats.xenLight's 'type' attribute" type [
+      "cfg"
+      "conf"
+    ];
+    {
+      type =
+        let
+          valueType =
+            oneOf [
+              bool
+              float
+              int
+              path
+              str
+              (listOf valueType)
+              (listOf (attrsOf valueType))
+            ]
+            // {
+              description = "xl.${type} value";
+            };
+        in
+        attrsOf valueType;
+      generate =
+        let
+          # Modified version of lib.generators.toKeyValue that does not use
+          # newlines and parses Xen's `SPEC` and `SPEC_STRING` value types.
+          generator =
+            let
+              inherit (lib)
+                all
+                concatLists
+                concatStrings
+                concatStringsSep
+                flatten
+                hasPrefix
+                hasSuffix
+                isAttrs
+                isList
+                isString
+                mapAttrs
+                mapAttrsToList
+                optionalString
+                removePrefix
+                removeSuffix
+                ;
+
+              # This prevents standardisedString from adding extra quotes to SPECs and SPEC_STRINGs
+              escapedString = val: mapAttrs (name: value: if (isString value) then ''{${value}}'' else value) val;
+
+              # This function:
+              # - Converts our native `true` and `false` types to numeric booleans,
+              # - Adds quotes to strings that aren't lists or escaped with '{}'.
+              standardisedString =
+                v:
+                if isString v then
+                  if ((hasPrefix "[" v) && (hasSuffix "]" v)) then
+                    v
+                  else if ((hasPrefix "{" v) && (hasSuffix "}" v)) then
+                    removePrefix "{" (removeSuffix "}" v)
+                  else
+                    ''"${v}"''
+                else if v == true then
+                  1
+                else if v == false then
+                  0
+                else
+                  v;
+
+              mkKeyValue = lib.generators.mkKeyValueDefault { } "=";
+
+              mkConfig =
+                {
+                  semicolon,
+                  quotes,
+                }:
+                k: v:
+                optionalString quotes ''"''
+                + (mkKeyValue k (standardisedString v))
+                + optionalString quotes ''"''
+                + optionalString semicolon ";";
+
+              mkConfigFile =
+                {
+                  semicolon ? true,
+                  quotes ? false,
+                }:
+                k: v: [
+                  (mkConfig { inherit semicolon quotes; } k (
+                    let
+                      specString = concatStringsSep "," (
+                        flatten (
+                          map (
+                            val:
+                            (concatStringsSep "" (
+                              [ ''"'' ]
+                              ++ [
+                                (concatStringsSep "," (
+                                  flatten (
+                                    mapAttrsToList (mkConfigFile {
+                                      semicolon = false;
+                                    }) (escapedString val)
+                                  )
+                                ))
+                              ]
+                              ++ [ ''"'' ]
+                            ))
+                          ) v
+                        )
+                      );
+
+                      spec = concatStringsSep "," (
+                        map (
+                          val:
+                          (concatStringsSep "" (
+                            flatten (
+                              map (
+                                val2:
+                                [ "[" ]
+                                ++ [
+                                  (concatStringsSep "," (
+                                    flatten (
+                                      mapAttrsToList (mkConfigFile {
+                                        semicolon = false;
+                                        quotes = true;
+                                      }) (escapedString val2)
+                                    )
+                                  ))
+                                ]
+                                ++ [ "]" ]
+                              ) val
+                            )
+                          ))
+                        ) v
+                      );
+
+                      standard = concatStringsSep "," (map (val: standardisedString val) v);
+
+                      keyValuePairs =
+                        if (all (x: isAttrs x) v) then
+                          specString
+                        else if (all (x: isList x) v) then
+                          spec
+                        else if (all (x: !isAttrs x) v) then
+                          standard
+                        else
+                          throw "pkgs.formats.xenLight: lists must include only attribute sets (SPEC_STRING), only lists (SPEC), or only simple types.";
+                    in
+                    if isList v then ''[${keyValuePairs}]'' else v
+                  ))
+                ];
+            in
+            attrs:
+            (removeSuffix ";" (
+              concatStrings (concatLists (mapAttrsToList (name: value: mkConfigFile { } name value) attrs))
+            ))
+            + "\n";
+        in
+        name: value: pkgs.writeText name (generator value);
+    };
 }
