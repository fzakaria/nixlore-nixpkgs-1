From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd-dispatcher: use writeShellScript to ease use
Date: Tue, 08 Apr 2025 08:05:31 +0000
Message-ID: <370347.rc2032634958@nixpkgs.nixlore.dev>
In-Reply-To: <370347.rc2031057680@nixpkgs.nixlore.dev>
References: <370347@nixpkgs.nixlore.dev> <370347.rc2031057680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370347#discussion_r2032634958
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkd-dispatcher.nix b/nixos/modules/services/networking/networkd-dispatcher.nix
> @@ -102,21 +102,23 @@ in
> [...]
> +                    pkgs.writeShellApplication {
> +                      inherit name;
> +                      text = cfg.script;
> +                    }
> +                  }/bin/${name} $out/${state}.d/${name}'') cfg.onState
> +              ))
> +            ) cfg.rules
> +          )}'';

Good Points. Thx.
