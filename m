From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault: implement RFC0042
Date: Sun, 25 Aug 2024 14:36:03 +0000
Message-ID: <328002.rc1730371891@nixpkgs.nixlore.dev>
In-Reply-To: <328002.rc1685524996@nixpkgs.nixlore.dev>
References: <328002@nixpkgs.nixlore.dev> <328002.rc1685524996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328002#discussion_r1730371891
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vault.nix b/nixos/modules/services/security/vault.nix
> @@ -6,41 +6,31 @@ let
> [...]
> -        telemetry {
> -          ${cfg.telemetryConfig}
> -        }
> -      ''}
> -    ${cfg.extraConfig}
> -  '';
> +  format = pkgs.formats.json {};
> +  configFile = format.generate "vault.hcl.json" (filterAttrsRecursive (_: v: v != null) cfg.settings);

@MattSturgeon 

> * An `isDefinedExplicitly` option attr, true when `isDefined`, but without using the `default`.

This can also be achieved with a function from option to bool, by looking at the `highestPrio` attribute. This is more efficient, because the large amount of options that are in memory would each need an extra field. Not a big deal normally - just not preferable, because it bloats the already somewhat expensive module system.



> 2\. Add an `apply` function to the submodule option.

This is more strict than necessary, leading to infinite recursions when a setting is defined in terms of another setting in a way that would be valid without the `apply` (and using `lazyAttrsOf` instead of `attrsOf`, if applicable)

I'd recommend to do it right before generating the config, as shown in my suggestion above. It is almost equivalent, but more robust that way.
