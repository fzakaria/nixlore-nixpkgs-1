From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 20:15:11 +0000
Message-ID: <380005.rc1947132275@nixpkgs.nixlore.dev>
In-Reply-To: <380005.rc1946245110@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.rc1946245110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1947132275
X-GitHub-Login: wolfgangwalther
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

> If we go this route, it would be a good idea to start deprecating equality, which can more or less be done by adding an attribute that prints a warning when its value is evaluated.

I made a few tests and this approach essentially relies on implementation details of `nix`, because whether the error is thrown or not depends on the order of comparisons.

Example:

```
nix-repl> { a = "good"; bad = throw "bad"; } == { a = "better"; bad = throw "bad"; }
false
```

I assume the order of comparison is essentially based on a hash of the attr name or so.

This case only comes up when the two attrsets are different, then `==` and `!=` can short-circuit.

In practice, since we are comparing two platforms, we can assume the most likely case to be that they are equal, for a non-cross build. In that case - this would still throw.

TLDR: Should work, just had to convince myself.

But: There is also [this note](https://github.com/NixOS/nixpkgs/pull/238331#issuecomment-1600066095). Do we need to consider this? The link in that comment is dead and I couldn't easily reproduce the claim, yet.
