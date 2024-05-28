From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Tue, 28 May 2024 19:45:23 +0000
Message-ID: <303849.rc1617812745@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1617804504@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1617804504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1617812745
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -71,8 +71,6 @@ let
>      final = {
>        # Prefer to parse `config` as it is strictly more informative.
>        parsed = parse.mkSystemFromString (if args ? config then args.config else args.system);
> -      # Either of these can be losslessly-extracted from `parsed` iff parsing succeeds.
> -      system = parse.doubleFromSystem final.parsed;
>        config = parse.tripleFromSystem final.parsed;

Ah, I have found an example:

- `pkgsCross.gnu32.pkgsMusl.stdenv.hostPlatform.parsed.abi.name` returns "musl"
- but `pkgsCross.gnu32.pkgsMusl.stdenv.hostPlatform.config` still returns "i686-unknown-linux-gnu"

So `config` does not match `parsed` anymore.

This is only introduced in this branch, because localSystem/crossSystem are passed on between package sets. The principal problem in `elaborate` exists already, though - it just can't entirely be fixed without breaking mingw-cases.

I have not looked into `systems/parse`, but I suspect it might not be easy to to actually make `tripleFromSystem` return the mingw32, i.e. be truely lossless. Otherwise.. it would probably have happened already?
