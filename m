From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: configure it via module system
Date: Mon, 16 Sep 2024 12:39:21 +0000
Message-ID: <342188.rc1761071596@nixpkgs.nixlore.dev>
In-Reply-To: <342188.rc1760956594@nixpkgs.nixlore.dev>
References: <342188@nixpkgs.nixlore.dev> <342188.rc1760956594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342188#discussion_r1761071596
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bochs/options.nix b/pkgs/by-name/bo/bochs/options.nix
> @@ -0,0 +1,17 @@
> [...]
> +  stdenv,
> +  ...
> +}:
> +
> +{
> +  options = {
> +    interfaces = lib.mkOption {
> +      default = [ "SDL2" "term" "wx" "x11" ];

> Like the previous commit?
> [0e3afc4](https://github.com/NixOS/nixpkgs/commit/0e3afc49b1f4a4bb24235fa3f3c14d7b905b3005)

Yes, like that.

> Like this?
> 
> ```nix
> options = {
>   interfaces = lib.mkOption {
>     default = {
>       sdl =  true;
>       term =  true;
>       # . . .
>     };
>   };
> };
> ```

Not quite. This issues because setting the option overrides the entire default attrset, leaving only the overridden values.

What I meant is an RFC42 settings-like option.

This lends itself to scenarios where there are a bunch of settings where it's unreasonable effort to have individual options for each or where you only want to specify a subset of all settings the program can understand.

For packages, I think that's a rather rare requirement though and I don't think it's necessary here.
