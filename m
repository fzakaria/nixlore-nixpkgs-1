From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.systems.inspect: deprecate isEfi
Date: Wed, 01 Nov 2023 08:01:55 +0000
Message-ID: <264297.rc1378495879@nixpkgs.nixlore.dev>
In-Reply-To: <264297.rc1375821969@nixpkgs.nixlore.dev>
References: <264297@nixpkgs.nixlore.dev> <264297.rc1375821969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264297#discussion_r1378495879
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnu-efi/default.nix b/pkgs/development/libraries/gnu-efi/default.nix
> @@ -34,7 +34,9 @@ stdenv.mkDerivation rec {
>      description = "GNU EFI development toolchain";
>      homepage = "https://sourceforge.net/projects/gnu-efi/";
>      license = licenses.bsd3;
> -    platforms = platforms.linux;
> +    platforms = with lib.systems.inspect.patterns; map (pat: pat // isLinux) ([
> +      isArmv6 ] ++ isArmv7 ++ [ isArmv8 isRiscV isx86
> +    ]);

> Using doubles strings rather than patterns would make the code here less complicated, and have the same effect, right?

Not exactly.

The `isEfi` predicate that I removed uses a pattern, so to get precisely the same effect I used a pattern here.  The main issue is that the `{ cpu = { family = "arm"; version = 6,7; }; }` patterns will match any string with the prefix `armv6`/`armv7`, and likewise for `version = 8` with `aarch64`.  There are quite a lot of these, with more being added all the time apparently (`aarch64ec`!?)

Also double-strings are icky gross.

> It's not something we're going to move away from one package at a time regardless…

I dunno, isn't incremental migration the easy way to do it?
