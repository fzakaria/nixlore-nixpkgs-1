From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 14 Jun 2024 21:21:53 +0000
Message-ID: <311811.rc1640366216@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632395543@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632395543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1640366216
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
> @@ -30,7 +30,9 @@ let
>          priority = 10;
>          platforms = platforms.${stdenv.hostPlatform.parsed.kernel.name} or platforms.all;
>        };
> -      passthru = { inherit provider; };
> +      passthru = { inherit provider; } // lib.optionalAttrs (builtins.hasAttr "binlore" providers) {

If by this you mean push them out into the packages where these all come from, I think I mostly agree.

I tried that first and ended up settling with implementing them here for a few expedience reasons, the foremost of which was not really being able to figure out how to splice it in to some of the macOS commands which are already fairly abstractly sliced out of source releases in a way that makes it hard to tell where and how to intervene and also be able to pair up lore overrides for the commands we care about.

Looking around at the implementation of `diskdev_cmds` in https://github.com/NixOS/nixpkgs/tree/master/pkgs/os-specific/darwin/apple-source-releases may clarify why I backed off of that (but I'm happy to do it if you can tell how we could accomplish it in a way that's as or more straightforward than what I have now?)
