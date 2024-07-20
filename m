From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vault: implement RFC0042
Date: Sat, 20 Jul 2024 19:42:14 +0000
Message-ID: <328002.rc1685524996@nixpkgs.nixlore.dev>
In-Reply-To: <328002.patch.6f395160a99d@nixpkgs.nixlore.dev>
References: <328002@nixpkgs.nixlore.dev> <328002.patch.6f395160a99d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328002#discussion_r1685524996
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

Filtering out `null` means that settings can't be "nulled out" if they have a non-empty default value in Vault.
I don't know whether this is the case, or will be, but perhaps it could be filtered based on whether the option is defined.
This additionally makes the generated documentation a bit more accurate.

```suggestion
  filteredConfig = filterAttrsRecursive (_name: optOrTree: isOption optOrTree -> optOrTree.isDefined) opt.settings;
  configFile = format.generate "vault.hcl.json" filteredConfig);
```

I haven't tested this, so it probably needs a bit of tweaking here or there, or maybe it's just not feasible.

Note the reference to `opt` instead of `cfg` and the logical implication operator `->`.

With this in place, you can and should remove the `nullOr`s and the `default`s, as well as the `submodule`s, so that `optOrTree` is actually a tree in those nodes.
