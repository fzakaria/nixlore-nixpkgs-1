From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: change module logic that sets STARSHIP_CONFIG to not override user config
Date: Wed, 22 Nov 2023 17:16:10 +0000
Message-ID: <268156.rc1402439081@nixpkgs.nixlore.dev>
In-Reply-To: <268156.patch.ed84add1578e@nixpkgs.nixlore.dev>
References: <268156@nixpkgs.nixlore.dev> <268156.patch.ed84add1578e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268156#discussion_r1402439081
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/starship.nix b/nixos/modules/programs/starship.nix
> @@ -44,21 +44,27 @@ in
>    config = mkIf cfg.enable {
>      programs.bash.${initOption} = ''
>        if [[ $TERM != "dumb" ]]; then
> -        export STARSHIP_CONFIG=${settingsFile}
> +        if [[ ! -f "$HOME/.config/starship.toml" ]]; then

this looks weird, aint that an XDG path ? shouldn't it be using `${XDG_CONFIG_HOME:-.config}` ? is it possible to ask the starship executable instead what settings it loaded ?

Does  the home-manager module export STARSHIP_CONFIG ? in which case nixos could just set it conditionnally.
