From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: lib.asserts migrate to doc-comments
Date: Sun, 03 Mar 2024 06:19:18 +0000
Message-ID: <292310.rc1510181607@nixpkgs.nixlore.dev>
In-Reply-To: <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
References: <292310@nixpkgs.nixlore.dev> <292310.patch.9f1b6f705761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292310#discussion_r1510181607
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -2,78 +2,122 @@
> [...]
> +
> +    `pred`
> +
> +    : Predicate that needs to succeed, otherwise `msg` is thrown
> +
> +    `msg`
> +
> +    : Message to throw in case `pred` fails

I've been documenting the types next to the arguments/attributes, but the `lib` functions have the "Type" header which has this information too, although separate from the actual arguments/attributes. I like the "Type" header because it gives a good high-level shape of the function, but I'm suggesting a few improvements on the argument list to keep it closer to the docs for functions outside `lib`:
(applies to other functions too)

```suggestion
    1. `pred` (Bool)

       : Predicate that needs to succeed, otherwise `msg` is thrown

    2. `msg` (String)

       : Message to throw in case `pred` fails
```

Justification for the suggestions:
- this function takes two arguments, so the ordered list helps the reader know what argument they're looking at (e.g. it makes it easy for them to look up the 4th argument to a 5-argument function, for example).
- Let's also keep the type close to the arguments to make it easier for someone looking up a specific argument in isolation.

(In case one of these arguments were an attribute set, I already tested that using nested definition lists works in the rendered manual)
