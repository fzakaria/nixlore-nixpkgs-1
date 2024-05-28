From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Tue, 28 May 2024 19:36:58 +0000
Message-ID: <303849.rc1617804504@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1617804504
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

Turns out the comment here is not true. `config` can **not** be losslessly extracted. I don't know whether there are others, but the `-mingw32` configs in `examples.nix` come back as `-windows-gnu`. Because of this, I was not able to move `config = ...` down to where `system = ...` is now.

I'm not sure whether this means that there is still the possibility that a package layer can change `parsed` to something that doesn't match a previously given `config` value - and then both differ. I couldn't reproduce it, so far.
