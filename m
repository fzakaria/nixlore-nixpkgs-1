From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd-dispatcher: use writeShellScript to ease use
Date: Thu, 10 Apr 2025 12:45:59 +0000
Message-ID: <370347.rc2037262701@nixpkgs.nixlore.dev>
In-Reply-To: <370347.rc2034134425@nixpkgs.nixlore.dev>
References: <370347@nixpkgs.nixlore.dev> <370347.rc2034134425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370347#discussion_r2037262701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
> @@ -103,21 +103,26 @@ in
> [...]
> -                destination = "/${state}.d/${name}";
> -                executable = true;
> -              }
> -            ) cfg.onState)
> -          ) cfg.rules;
> -        };
> +        scriptDir =
> +          pkgs.runCommand "networkd-dispatcher-script-dir" { } ''

This quote is required as otherwise we end up with something like this:

```
Environment="networkd_dispatcher_args=--verbose --script-dir '/nix/store/gzbssvkb46wx9wnafwcbw5j3nv341v1g-networkd-dispatcher-script-dirmkdir -p $out/routable.d\nln -s /nix/store/4p57jf4v7pzkcs7ji2gpcjx3h2885w80-50-tailscale/bin/50-tailscale $out/routable.d/50-tailscale\n'"
```
