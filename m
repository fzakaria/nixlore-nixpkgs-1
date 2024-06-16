From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Sun, 16 Jun 2024 09:49:30 +0000
Message-ID: <292485.rc1641770407@nixpkgs.nixlore.dev>
In-Reply-To: <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1641770407
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -23,7 +23,13 @@ let
>        configEnv = lib.concatMapAttrs (name: value: lib.optionalAttrs (value != null) {
>          ${nameToEnvVar name} = if lib.isBool value then lib.boolToString value else toString value;
>        }) cfg.config;
> -    in { DATA_FOLDER = "/var/lib/bitwarden_rs"; } // lib.optionalAttrs (!(configEnv ? WEB_VAULT_ENABLED) || configEnv.WEB_VAULT_ENABLED == "true") {
> +    in {
> +      DATA_FOLDER = (
> +        if lib.versionAtLeast config.system.stateVersion "24.05"

This should by now be 24.11 probably.
