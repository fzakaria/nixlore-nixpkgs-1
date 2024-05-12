From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/input-method: deprecate .enabled option; add .type and .enable options
Date: Sun, 12 May 2024 08:40:46 +0000
Message-ID: <310708.rc1597583322@nixpkgs.nixlore.dev>
In-Reply-To: <310708.rc1597345108@nixpkgs.nixlore.dev>
References: <310708@nixpkgs.nixlore.dev> <310708.rc1597345108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310708#discussion_r1597583322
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

You're right. We should not use mk(Removed|Renamed)OptionModule here.
Removing that fixes the tests.

What we could do (to ensure that users get a warning with `.enabled`) is to set `config.warnings` if `.enabled != null`.
