From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pay-respects: fix environment config
Date: Sat, 25 Jan 2025 01:21:17 +0000
Message-ID: <376453.rc1929427425@nixpkgs.nixlore.dev>
In-Reply-To: <376453.patch.41f6c055043e@nixpkgs.nixlore.dev>
References: <376453@nixpkgs.nixlore.dev> <376453.patch.41f6c055043e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376453#discussion_r1929427425
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/pay-respects.nix b/nixos/modules/programs/pay-respects.nix
> @@ -169,16 +169,19 @@ in
> [...]
> -      ]
> -      ++ map (rule: {
> -        etc."xdg/pay-respects/rules/${rule.command}.toml".source = generate "${rule.command}.toml" rule;
> -      }) cfg.runtimeRules
> -    );
> +
> +    environment = {
> +      etc = builtins.listToAttrs (

```suggestion
      etc = listToAttrs (
```
Inherit from `lib` for consistency with the rest of the module.
