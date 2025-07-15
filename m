From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Tue, 15 Jul 2025 19:08:55 +0000
Message-ID: <416720.rc2208439211@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2208351893@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2208351893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2208439211
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -2,160 +2,200 @@
> [...]
> +        example = { };
> +        type = types.addCheck (types.attrsOf unitOption) check.resolved;
> +        description = ''
> +          Each attribute in this set specifies an option in the `[Resolve]` section of the service configuration. See {manpage}`resolved.conf(5)` for details.
> +        '';
> +      };
> +
> +      extraConfig = mkOption {

In the case that there exists and option/string of some kind that the settings is unable to parse correctly?

That seems very unlikely to me, but I understand that we should always expose an extraConfig just in case it is required.
