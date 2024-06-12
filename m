From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmscon: configure keymap from xserver xkb config
Date: Wed, 12 Jun 2024 21:49:48 +0000
Message-ID: <271914.rc1637145473@nixpkgs.nixlore.dev>
In-Reply-To: <271914.patch.6447fae5d020@nixpkgs.nixlore.dev>
References: <271914@nixpkgs.nixlore.dev> <271914.patch.6447fae5d020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271914#discussion_r1637145473
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/kmscon.nix b/nixos/modules/services/ttys/kmscon.nix
> @@ -101,11 +109,20 @@ in {
> [...]
> -    services.kmscon.extraConfig =
> +    services.kmscon.extraConfig = lib.optionalString cfg.useXkbConfig (
> +      with config.services.xserver; ''
> +        xkb-model=${xkbModel}
> +        xkb-layout=${layout}
> +        xkb-options=${xkbOptions}
> +      '' + lib.optionalString (xkbVariant != "") ''
> +        xkb-variant=${xkbVariant}

Nice! These `xserver` settings were renamed since you created the PR, which enables you to do something like this:
```nix
services.kmscon.extraConfig = lib.optionalString cfg.useXkbConfig (
  lib.mapAttrs
    (n: v: if v != "" then "xkb-${n}=${v}" else "")
    config.services.xserver
) + ( # ...
```
This way, the `!= ""` check would be consistent with all options, you get rid of the `with <>;` prefix, and you rely upon the `xkb.${n}` naming of the options (thanks to the renaming), which is consistent thankfully with the `kmscon` naming of the options.
