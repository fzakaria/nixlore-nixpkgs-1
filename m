From: =?utf-8?q?Aurimas_Bla=C5=BEulionis?= <0x60@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] syncthing: handle encryptionPassword secret
Date: Wed, 19 Feb 2025 17:43:07 +0000
Message-ID: <383442.patch.848e754b8156@nixpkgs.nixlore.dev>
In-Reply-To: <383442@nixpkgs.nixlore.dev>
References: <383442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383442/commits/848e754b8156a878050dd12b54e0c12b454fdf59
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rewrite the syncthing config update script to embed secrets into the
json request. Specifically, we handle the `encryptionPassword` secret.
With this code, the user can embed path to the encrpyption password for
a given device the folder is shared with, and have it loaded in, without
touching the nix store.
---
 .../modules/services/networking/syncthing.nix | 70 ++++++++++++++++++-
 1 file changed, 67 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index f76509d78b69..6e3150891250 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -128,9 +128,73 @@ let
               # don't exist in the array given. That's why we use here `POST`, and
               # only if s.override == true then we DELETE the relevant folders
               # afterwards.
-              (map (new_cfg: ''
-                curl -d ${lib.escapeShellArg (builtins.toJSON new_cfg)} -X POST ${s.baseAddress}
-              ''))
+              (map (
+                new_cfg:
+                let
+                  isSecret = attr: value: builtins.isString value && attr == "encryptionPassword";
+
+                  resolveSecrets =
+                    attr: value:
+                    if builtins.isAttrs value then
+                      # Attribute set: process each attribute
+                      builtins.mapAttrs (name: val: resolveSecrets name val) value
+                    else if builtins.isList value then
+                      # List: process each element
+                      map (item: resolveSecrets "" item) value
+                    else if isSecret attr value then
+                      # String that looks like a path: replace with placeholder
+                      let
+                        varName = "secret_${builtins.hashString "sha256" value}";
+                      in
+                      "\${${varName}}"
+                    else
+                      # Other types: return as is
+                      value;
+
+                  # Function to collect all file paths from the configuration
+                  collectPaths =
+                    attr: value:
+                    if builtins.isAttrs value then
+                      concatMap (name: collectPaths name value.${name}) (builtins.attrNames value)
+                    else if builtins.isList value then
+                      concatMap (name: collectPaths "" name) value
+                    else if isSecret attr value then
+                      [ value ]
+                    else
+                      [ ];
+
+                  # Function to generate variable assignments for the secrets
+                  generateSecretVars =
+                    paths:
+                    concatStringsSep "\n" (
+                      map (
+                        path:
+                        let
+                          varName = "secret_${builtins.hashString "sha256" path}";
+                        in
+                        ''
+                          if [ ! -r ${path} ]; then
+                            echo "${path} does not exist"
+                            exit 1
+                          fi
+                          ${varName}=$(<${path})
+                        ''
+                      ) paths
+                    );
+
+                  resolved_cfg = resolveSecrets "" new_cfg;
+                  secretPaths = collectPaths "" new_cfg;
+                  secretVarsScript = generateSecretVars secretPaths;
+
+                  jsonString = builtins.toJSON resolved_cfg;
+                  escapedJson = builtins.replaceStrings [ "\"" ] [ "\\\"" ] jsonString;
+                in
+                ''
+                  ${secretVarsScript}
+
+                  curl -d "${escapedJson}" -X POST ${s.baseAddress}
+                ''
+              ))
               (lib.concatStringsSep "\n")
             ]
             /*
