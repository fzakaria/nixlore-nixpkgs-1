From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Fri, 28 Jun 2024 19:44:46 +0000
Message-ID: <311811.rc1659246000@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632408209@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632408209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1659246000
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/binlore/default.nix b/pkgs/development/tools/analysis/binlore/default.nix
> @@ -56,58 +56,160 @@ let
> [...]
> +
> +    Writing every override explicitly in a Nix list would be tedious
> +    for large packages, but this small shell DSL enables us to express
> +    many overrides efficiently via pathname expansion/globbing.
> +
> +    Here's a very general example of both functions:
> +
> +    passthru.binlore = (binlore.synthesize finalAttrs.finalPackage ''

I explored the first approach, but I didn't like how verbose it was in `finalAttrs.finalPackage`  cases (and that it'd pull in extra dependencies unnecessarily in some cases).

Latest push adopts a 4th approach here that required less all-around change. `passthru.binlore` is now an attrset namespaced by output name. 

While there are no cases that need this behavior in the current set, I did test this out with a smaller change on top of nixpkgs-unstable by adding lore overrides for both glib.bin and glib.dev. I can push that up on a separate branch if anyone needs ~proof :)

Tentatively marking resolved, but I'm open to re-litigating the approach.
