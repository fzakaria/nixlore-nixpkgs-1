From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Add `types.attrTag`
Date: Wed, 31 Jan 2024 22:41:07 +0000
Message-ID: <284551.rc1473565506@nixpkgs.nixlore.dev>
In-Reply-To: <284551.patch.35fe538330b7@nixpkgs.nixlore.dev>
References: <284551@nixpkgs.nixlore.dev> <284551.patch.35fe538330b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284551#discussion_r1473565506
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -613,6 +618,95 @@ rec {
> [...]
> +                    checkedValueDefs
> +                  ).value;
> +              }
> +            else throw "The option `${showOption loc}` is defined as ${lib.strings.escapeNixIdentifier choice}, but ${lib.strings.escapeNixIdentifier choice} is not among the valid choices (${choicesStr}). Value ${choice} was defined in ${showFiles (getFiles defs)}.";
> +        nestedTypes = tags;
> +        functor = (defaultFunctor "attrTagWith") // {
> +          payload = { inherit tags; };
> +          binOp =

There's a potential minor issue with supporting type merging, because users may write code like this:

```nix
{
  tag1 = 0;
  tag2 = 1;
}.${config.my.option}
```

And if some third-party module specifies another tag, this code breaks, without any good way to fix it.

Though I guess if we document that code needs to handle arbitrarily many tags, it might be fine.
