From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vaultwarden: make state directory configurable
Date: Sun, 03 Mar 2024 23:04:24 +0000
Message-ID: <292851.rc1510421362@nixpkgs.nixlore.dev>
In-Reply-To: <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
References: <292851@nixpkgs.nixlore.dev> <292851.patch.5954b49408b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292851#discussion_r1510421362
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -25,7 +25,7 @@ let
>        configEnv = concatMapAttrs (name: value: optionalAttrs (value != null) {
>          ${nameToEnvVar name} = if isBool value then boolToString value else toString value;
>        }) cfg.config;
> -    in { DATA_FOLDER = "/var/lib/bitwarden_rs"; } // optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
> +    in { DATA_FOLDER = cfg.stateDir; } // optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {

```suggestion
    in {
      DATA_FOLDER = cfg.stateDir;
    } // optionalAttrs (configEnv.WEB_VAULT_ENABLED or "true" == "true") {
```
