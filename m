From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binlore: migrate override lore to package passthru
Date: Sat, 15 Jun 2024 20:22:57 +0000
Message-ID: <311811.rc1641439186@nixpkgs.nixlore.dev>
In-Reply-To: <311811.rc1632408209@nixpkgs.nixlore.dev>
References: <311811@nixpkgs.nixlore.dev> <311811.rc1632408209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311811#discussion_r1641439186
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

Good point/question, though I may need some advice.

I may be misunderstanding since I haven't intentionally crossed this bridge, but some naive play from CLI suggests passthru is reachable from each output, so I guess all we'd _have_ to do is make sure it's possible to generate one lore attr covering all of the outputs.

I guess I can imagine several approaches, but the best are probably:
1. Don't try to do the current convenience bit where the API cds into the output directory to expand/test the paths--make the call-sites explicitly inline the relevant output and do the expansion (and path testing) from there. Script format gets a little less efficient, but for most uses it'd be roughly balanced by dropping the 1st arg.
2. Accept a list instead of a single drv, try each path on every output in the list and only error if there's no match at all. Keeps the script format efficient but the implementation will get more complex in order to try expanding and testing each path on each drv and failing if a particular path didn't exist in any of them.
3. Basically the above, but auto-enumerate all of the outputs and try them all. This would keep the API simpler, but I guess on the fringe it'll force Nix to realize some outputs it wouldn't otherwise need if the lore override isn't cached.

I was imagining the second at first, but thinking it out a few steps has me leaning towards the first. WDYT? :)
