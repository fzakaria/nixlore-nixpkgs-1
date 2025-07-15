From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Tue, 15 Jul 2025 18:46:57 +0000
Message-ID: <416720.rc2208356674@nixpkgs.nixlore.dev>
In-Reply-To: <416720.patch.ab385083dca8@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.patch.ab385083dca8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2208356674
X-GitHub-Login: SuperSandro2000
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

Why not use a submodule type and write the default into that? Then we also wouldn't loose the option description and could better document the defaults.
