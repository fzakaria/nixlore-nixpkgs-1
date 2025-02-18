From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/nixpkgs: add option to specify Nixpkgs source path
Date: Tue, 18 Feb 2025 07:05:43 +0000
Message-ID: <373201.rc1959175834@nixpkgs.nixlore.dev>
In-Reply-To: <373201.rc1922726784@nixpkgs.nixlore.dev>
References: <373201@nixpkgs.nixlore.dev> <373201.rc1922726784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373201#discussion_r1959175834
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -218,6 +218,34 @@ runCmd() {
> [...]
> +    # Try config.nixpkgs.source from NixOS config
> +    if nixpkgsPath=$(test -n "$NIXOS_CONFIG" && runCmd nix-instantiate --eval --expr "
> +     (import <nixpkgs/nixos> {
> +       configuration = {
> +         imports = [ $NIXOS_CONFIG ];
> +         _module.check = false;
> +       };
> +     }).config.nixpkgs.source

@nyabinary There's not much else to say as infinisil NAKed this idea.
From a UX point of view I think my solution is better, but the implementation is really hacky, so I'm ok with https://github.com/NixOS/nixpkgs/pull/333788 being chosen.
