From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Fri, 07 Feb 2025 09:39:13 +0000
Message-ID: <380005.rc1946245110@nixpkgs.nixlore.dev>
In-Reply-To: <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev> <380005.patch.4eca30db7da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#discussion_r1946245110
X-GitHub-Login: roberth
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

We have previously tried to make them comparable via `==`
- https://github.com/NixOS/nixpkgs/pull/238331

Currently such comparisons only work for the exact ones in a single `pkgs` instance, because they are deduplicated, making them identical instead of just equal (which they wouldn't be thanks to a pointer comparison quirk).

This change would put the final nail in the coffin for platform equality. Whereas with a canonicalization function like `elaborate` this is achievable, if you preserve the original input, you'll have an equality that works most of the time, but reports `false` when equal platforms are constructed with equivalent syntaxes.

A lot of code currently relies on this equality, which works by virtue of the deduplication, which we can keep doing, but I do believe that this may be an anti-pattern. Usually `canExecute` would be more accurate.

If we go this route, it would be a good idea to start deprecating equality, which can more or less be done by adding an attribute that prints a warning when its value is evaluated.
```nix
# top of file
let
  # top-level binding => only print once
  warnSystemEquals = lib.warn "It seems that you're comparing platform attrsets using plain == equality, which is not supported, and will result in an error soon. Use `--abort-on-warn` to find the location of this warning. If equality (a == b) was used, try (a.canExecute b) instead. If equality was not used, you may avoid this warning by filtering out the attribute `warnAboutEquality`." null;
in
# rest of systems.nix

  elaborate = 
    # ...
    <result> // {
      warnAboutEquality = warnSystemEquals;
    };
```
