From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Tue, 28 May 2024 20:05:06 +0000
Message-ID: <303849.rc1617832059@nixpkgs.nixlore.dev>
In-Reply-To: <303849.rc1617804504@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev> <303849.rc1617804504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#discussion_r1617832059
X-GitHub-Login: Ericson2314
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

Adam Joseph's old PR had something to fix the MinGW cases, btw. We should continue just fixing that.
