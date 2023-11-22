From: "reedriley" <reedriley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/starship: change module logic that sets STARSHIP_CONFIG to not override user config
Date: Wed, 22 Nov 2023 19:05:19 +0000
Message-ID: <268156.rc1402590147@nixpkgs.nixlore.dev>
In-Reply-To: <268156.rc1402439081@nixpkgs.nixlore.dev>
References: <268156@nixpkgs.nixlore.dev> <268156.rc1402439081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268156#discussion_r1402590147
X-GitHub-Login: reedriley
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

You're probably right about the `XDG_CONFIG_HOME` being "more ideal" - but the `starship` config documentation has this listed as a static path here: https://starship.rs/config/

I just went and double checked [the source code](https://github.com/starship/starship/blob/686bda1706e5b409129e6694639477a0f8a3f01b/src/configure.rs#L651) as well and I think it might actually be hard-coded to the home directory?  (Not a Rust or Starship expert here though - so I could be mistaken?)

Home manager doesn't export `STARSHIP_CONFIG` in it's module; it just creates the config file at the right path.

How about a compromise?  I'll go and amend this to include a comment referencing the fact that starship appears to use a hardcoded config path - so our descendants will understand why this is a little weird?
