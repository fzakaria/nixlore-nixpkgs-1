From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: deprecate .enabled option; add .type and .enable options
Date: Sat, 11 May 2024 03:28:07 +0000
Message-ID: <310708.rc1597345108@nixpkgs.nixlore.dev>
In-Reply-To: <310708.patch.bcc7eff2c580@nixpkgs.nixlore.dev>
References: <310708@nixpkgs.nixlore.dev> <310708.patch.bcc7eff2c580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310708#discussion_r1597345108
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
> @@ -28,8 +30,10 @@ in
>  {
>    options.i18n = {
>      inputMethod = {
> -      enabled = mkOption {
> -        type    = types.nullOr (types.enum [ "ibus" "fcitx5" "nabi" "uim" "hime" "kime" ]);
> +      enabled = mkEnableOption "an additional input method type";

```suggestion
      enable = mkEnableOption "an additional input method type";
```
for consistency with any other module.
Then we also add a `mkRenamedOptionModule` entry to `imports`

Also I'd adjust the defaults for the new options, for a smoother transition, i.e. set `enable`'s default to `enabled != null` and `type`'s default to `enabled`
