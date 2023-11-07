From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mobilizon: use Elixir 1.15
Date: Tue, 07 Nov 2023 10:58:02 +0000
Message-ID: <266035.rc1384741434@nixpkgs.nixlore.dev>
In-Reply-To: <266035.rc1384726518@nixpkgs.nixlore.dev>
References: <266035@nixpkgs.nixlore.dev> <266035.rc1384726518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266035#discussion_r1384741434
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6030,8 +6030,6 @@ with pkgs;
>    moar = callPackage ../tools/misc/moar { };
>  
>    mobilizon = callPackage ../servers/mobilizon {
> -    elixir = elixir_1_14;

Sure, but how would that work in practice?

As in, in a month or two, 1.16 comes out.  Somebody opens a PR to add elixir_1_16 to nixpkgs and make it the default.
- The first problem is that the elixir bump probably won't trigger a rebuild of mobilizon automatically, so we may not know that it's broken.
- The second problem is that, even if we know that it's broken, what do we do then?  Do we poke you on that PR and ask you to contribute to it (probably by bumping the mobilizon version)?  Do we have to re-guess the right invocation to override elixir to 1_15 for mobilizon only, and then maybe discover that this is untestable because the tests broke for some reason?

The alternative is that mobilizon is pinned to 1_15 by default.  When 1_16 gets added to the tree, we can search all-packages.nix for elixir_1_15 and poke the maintainers of those apps to bump the version in their own PRs.
