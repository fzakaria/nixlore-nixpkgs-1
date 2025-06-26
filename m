From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.vault-agent: Omitting template generates invalid configuration file
Date: Thu, 26 Jun 2025 18:04:25 +0000
Message-ID: <420208.c3009360055@nixpkgs.nixlore.dev>
In-Reply-To: <420208@nixpkgs.nixlore.dev>
References: <420208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420208#issuecomment-3009360055
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are multiple different ways to go about this. I would be fine with either

Filtering out `template` if it is `null`:
```diff
diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index b16ee53f2cea..b9c8833f2ddd 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -78,6 +78,11 @@ let
                     };
                   };
 
+                  # Omit template option value if set to null (default) to allow vault-agent
+                  # user-cases that don't involve templating (e.g. auto_auth + sink), while
+                  # also keeping the option for self-documentation purposes.
+                  apply = lib.filterAttrs (n: v: n == "template" -> v != null);
+
                   default = { };
 
                   description =
```
or

Removing the `template` free-form sub-option for `services.vault-agent` but not for `services.consul-template`, while also omitting the default value, which in turn requires `consul-template` to always set a `template`.
```diff
diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index b16ee53f2cea..5d1bc9b92e40 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -59,21 +59,12 @@ let
                         '';
                       };
 
-                      template = lib.mkOption {
-                        default = null;
-                        type = with types; nullOr (listOf (attrsOf anything));
-                        description =
-                          let
-                            upstreamDocs =
-                              if flavour == "vault-agent" then
-                                "https://developer.hashicorp.com/vault/docs/agent/template"
-                              else
-                                "https://github.com/hashicorp/consul-template/blob/main/docs/configuration.md#templates";
-                          in
-                          ''
-                            Template section of ${flavour}.
-                            Refer to <${upstreamDocs}> for supported values.
-                          '';
+                      ${if flavour == "consul-template" then "template" else null} = lib.mkOption {
+                        type = with types; listOf (attrsOf anything);
+                        description = ''
+                          Template section of ${flavour}.
+                          Refer to <https://github.com/hashicorp/consul-template/blob/main/docs/configuration.md#templates> for supported values.
+                        '';
                       };
                     };
                   };
```
or

Removing the `template` free-form sub-option for both `services.vault-agent` and `services.consul-template`.
```diff
diff --git a/nixos/modules/services/security/vault-agent.nix b/nixos/modules/services/security/vault-agent.nix
index b16ee53f2cea..f78bacacc189 100644
--- a/nixos/modules/services/security/vault-agent.nix
+++ b/nixos/modules/services/security/vault-agent.nix
@@ -58,23 +58,6 @@ let
                           Path to use for the pid file.
                         '';
                       };
-
-                      template = lib.mkOption {
-                        default = null;
-                        type = with types; nullOr (listOf (attrsOf anything));
-                        description =
-                          let
-                            upstreamDocs =
-                              if flavour == "vault-agent" then
-                                "https://developer.hashicorp.com/vault/docs/agent/template"
-                              else
-                                "https://github.com/hashicorp/consul-template/blob/main/docs/configuration.md#templates";
-                          in
-                          ''
-                            Template section of ${flavour}.
-                            Refer to <${upstreamDocs}> for supported values.
-                          '';
-                      };
                     };
                   };
 
```
I do personally prefer the latter two variants, as that would simply omit the `template` option entirely instead of forcing the user to use one particular free-form sub-option format, given there are multiple different ways to express the same HCL in JSON. I am also not a huge fan of filtering out all `null` values so /shrug.

Let me know what you think (if you have a preference). I might open a PR for the latter variant in a day or two.
