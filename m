From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 11:11:06 +0000
Message-ID: <380005.rc1946366527@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc1946245110@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc1946245110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1946366527
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/default.nix b/lib/systems/default.nix
> @@ -36,14 +36,18 @@ let
>      compare the value with a reconstruction of itself, e.g. with `f == a: f a`,
>      or perhaps calling `elaborate` twice, and one will see reflexivity fail as described.
>  
> +    Additionally, elaborated systems contain their original "input" args. These
> +    should be ignored when checking equality because multiple inputs could produce
> +    the same elaborated systems.
> +

I was unsure whether it'd be preferred to keep such de-duplication and preserve referential equality (`==`), but of course this would be at the cost of loosing `input` for the de-duplicated platform.

It sounds like it'd be preferred to fully preserve all `input`s, at the cost of deprecating `==` comparison? So I'll add the warning you proposed, thanks for the suggestion.
