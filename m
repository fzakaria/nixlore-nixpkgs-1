From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Fri, 31 May 2024 15:29:43 +0000
Message-ID: <303849.rc1622594595@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1617804504@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1617804504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1622594595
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

> Adam Joseph's old PR had something to fix the MinGW cases, btw. We should continue just fixing that.

I looked into that, read through the discussions in the related PRs and... I think this would increase scope massively. I'm not familiar with all those `gnu-config` details etc. either. So that seemed like to big of a step for me to take here.

Instead I changed `systems.elaborate` in a different way: The problem is that `system`, `config` and `parsed` all depend on each other and should never be out-of-sync. Currently it's possible, because you can override all three of them. Additionally `config` can't be losslessly-extracted from `parsed`. Instead of fixing that, I opted to forbid overriding `parsed` - and then make everything depend on `config`. This is also principally more sound - because overriding the "parsed" result was not a good idea to begin with. The package sets are now changed to override `config` instead - and since the package sets only do this in cases where `config` **can** be extracted from a changed parsed (i.e. musl doesn't work on windows etc.), this works fine. See 15c952885e8439eb05f66ba5648ba38efb5a3270.
