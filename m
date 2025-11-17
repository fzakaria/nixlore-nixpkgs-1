From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/services.resolved: Move to systemd tooling
Date: Mon, 17 Nov 2025 20:12:09 +0000
Message-ID: <416720.rc2535383561@nixpkgs.nixlore.dev>
In-Reply-To: <416720.rc2208356674@nixpkgs.nixlore.dev>
References: <416720@nixpkgs.nixlore.dev> <416720.rc2208356674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416720#discussion_r2535383561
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

After some work in this, it is possible to use submodules to specify the defaults.  
But I am not sure it is the wisest choice?
- I do not see submodules used that way for any of the other systemd things, while `networkd` does things the same way as here: https://github.com/NixOS/nixpkgs/blob/d34b2590608c08da72ee6220cbe3343a2d2e186d/nixos/modules/system/boot/networkd.nix. See the setting of "IPv6PrivacyExtensions".
-  The manpage is probably a better place/source for the descriptions of options that in nixpkgs?
- The defaults are very unlikely to be changing anytime soon, as they could be quite breaking to change, and there is little benefit to doing so it seems.

All of that aside, if you still prefer submodules we can switch to that no worries.
