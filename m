From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.fosphor: init at unstable-2024-03-23
Date: Tue, 16 Jan 2024 06:42:00 +0000
Message-ID: <280805.rc1452985585@nixpkgs.nixlore.dev>
In-Reply-To: <280805.rc1452817058@nixpkgs.nixlore.dev>
References: <280805@nixpkgs.nixlore.dev> <280805.rc1452817058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280805#discussion_r1452985585
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/mkDerivation.nix b/pkgs/development/gnuradio-modules/mkDerivation.nix
> @@ -7,8 +7,10 @@ mkDerivation:
> [...]
>  
>  # Check if it's supposed to not get built for the current gnuradio version
> -if (builtins.hasAttr "disabledForGRafter" args) &&
> -(lib.versionAtLeast unwrapped.versionAttr.major args.disabledForGRafter) then
> +if ((builtins.hasAttr "disabledForGRafter" args) &&
> +(lib.versionAtLeast unwrapped.versionAttr.major args.disabledForGRafter)) ||
> +((builtins.hasAttr "disabledForGRbefore" args) &&
> +(lib.versionOlder unwrapped.versionAttr.major args.disabledForGRbefore)) then

> I wonder if it will be better if we use something like `gnuradioAtLeast` and `gnuradioOlder`, just like `python.pythonAtLeast` `python.pythonOlder`. But if that is the case, we are going to modify all the files under `pkgs/development/gnuradio-modules/`. I would say let's keep that for another PR

Sounds great to me! However, we might want to `throw` some message if `disabledForGRafter` is used, because that argument might be used outside of nixpkgs in other people's flakes or alike.
