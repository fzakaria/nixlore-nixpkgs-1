From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: add option for flattening rulesetFile
Date: Sun, 04 Feb 2024 06:46:06 +0000
Message-ID: <285813.rc1477189038@nixpkgs.nixlore.dev>
In-Reply-To: <285813.patch.e686847d2064@nixpkgs.nixlore.dev>
References: <285813@nixpkgs.nixlore.dev> <285813.patch.e686847d2064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285813#discussion_r1477189038
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nftables.nix b/nixos/modules/services/networking/nftables.nix
> @@ -185,6 +185,19 @@ in
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = lib.mdDoc ''
> +        Flatten the rulesetFile instead of including it. It is useful when you want to
> +        apply the preCheckRuleset to the ruleset file.
> +
> +        This option will use "builtins.readFile" rather than "include" to handle the file.
> +        So it is expected that the file can be accessed from the sanbox environment.

```suggestion
        Use `builtins.readFile` rather than `include` to handle {option}`networking.nftables.rulesetFile`. It is useful when you want to apply {option}`networking.nftables.preCheckRuleset` to {option}`networking.nftables.rulesetFile`.

        ::: {.note}
        It is expected that {option}`networking.nftables.rulesetFile` can be accessed from the build sandbox.
        :::
```

https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#syntax
