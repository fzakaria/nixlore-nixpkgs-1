From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/promtail: configFile for passing path as config
Date: Thu, 07 Nov 2024 16:44:16 +0000
Message-ID: <322426.rc1833014227@nixpkgs.nixlore.dev>
In-Reply-To: <322426.patch.518bc9c5b3c0@nixpkgs.nixlore.dev>
References: <322426@nixpkgs.nixlore.dev> <322426.patch.518bc9c5b3c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322426#discussion_r1833014227
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/promtail.nix b/nixos/modules/services/logging/promtail.nix
> @@ -10,15 +10,29 @@ let
> [...]
>      enable = mkEnableOption "the Promtail ingresser";
>  
> -
>      configuration = mkOption {
>        type = (pkgs.formats.json {}).type;
>        description = ''
>          Specify the configuration for Promtail in Nix.
> +        This option is incompatible with `configFile`.

In my opinion, it would be nice if the description made it clear that if `configFile` is present, `configuration` is ignored.
And I would write out the names of the options.

```suggestion
        This option will be ignored if `services.promtail.configFile` is defined.
```
