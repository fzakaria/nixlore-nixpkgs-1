From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Tue, 15 Jul 2025 19:12:45 +0000
Message-ID: <416720.rc2208447118@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2208356674@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2208356674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2208447118
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/resolved.nix b/nixos/modules/system/boot/resolved.nix
> @@ -2,160 +2,200 @@
> [...]
> +            Domains = config.networking.search;
> +            LLMNR = true;
> +            DNSSEC = false;
> +            DNSOverTLS = false;
> +          }
> +        '';
> +        example = { };
> +        type = types.addCheck (types.attrsOf unitOption) check.resolved;

To my understanding we cannot use submodules and the systemd config value checking stuff.

The benefit of the systemd config checking stuff over just submodules seems to me that it is it gives us nice types like the bool options stuff, which allow for both nix booleans and strings matching what systemd takes.

But yes, it seems we lose the ability to set defaults nicely for that.

I knows that the systemd unit stuff exposes toplevel options for defaults, and then marks that only them or the settings.* equivalent can be set, but I am not sure that is wise?

I am happy to move ahead with either, genuinely do not know which is considered the correct approach.
