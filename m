From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Sun, 12 Jan 2025 17:29:20 +0000
Message-ID: <373201.rc1912497863@nixpkgs.nixlore.dev>
In-Reply-To: <373201.r2545476559@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.r2545476559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1912497863
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/nixpkgs.nix b/nixos/modules/misc/nixpkgs.nix
> @@ -359,6 +383,16 @@ in
> [...]
> +    system.extraSystemBuilderCmds = lib.mkIf (
> +      config.nixpkgs ? source
> +    ) "ln -s ${config.nixpkgs.source} $out/nixpkgs";
> +
> +    # Set nixpkgs in NIX_PATH if nix-channel is disabled
> +    nix.nixPath = lib.optional (
> +      config.nixpkgs ? source && !config.nix.channel.enable
> +    ) "nixpkgs=/run/current-system/nixpkgs";

I don't think it is necessary to link nixpkgs to system derivation. You can directly use `config.nixpkgs.source` in `config.nix.nixPath` option definition.

What if I don't want to have nixpkgs in nixPath? there is no enable/disable option for that.

`config.nixpkgs ? source` is not how you check if option is set or not, use `options.nixpkgs.source.isDefined`

```suggestion
    # Set nixpkgs in NIX_PATH if nix-channel is disabled
    nix.nixPath = lib.optional (
      options.nixpkgs.source.isDefined && !config.nix.channel.enable
    ) "nixpkgs=${config.nixpkgs.source}";
```
