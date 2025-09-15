From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lib/types: add `record` (simplified submodule)
Date: Mon, 15 Sep 2025 12:15:10 +0000
Message-ID: <334680.c3291866803@nixpkgs.nixlore.dev>
In-Reply-To: <334680@nixpkgs.nixlore.dev>
References: <334680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334680#issuecomment-3291866803
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> couldn't find a way to not break lazyness of options.

This can be a trap sometimes. Best to make sure that it's possible in plain Nix first.
For example, let's say an attrset is shaped like `{ fixed1 = ...; fixed2 = ...; } // optionals` (or flipped; usually doesn't matter).
`//` requires the attrNames of both sides, so the attrNames of optionals can't have self-references.
The only self-references are allowed in the attribute *values* (regardless of their origin, fixed/optional attrs).

-----

tl;dr I think we need to drop the `optional` attr, and split the required and optional fields, which can't be done for modules.

I think you're referring to option declarations. Which go a bit beyond what plain Nix operations do, except making sure the `fixed` attrs exist in the option value, which does help with self-references because `freeformType` does not support those afaik.

`record` can surely have a benefit when it comes to laziness, by not having to inspect each field declaration in order to see whether it has sub-fields or whether it is optional.
For instance the module system *allows* this, but only with `check = false;`:
```nix
nix-repl> with lib; (lib.evalModules { modules = [ { config._module.check = false; options.foo = mkOption { default = 1; }; options.bar = throw "nope"; } ]; }).config.foo
1
```
Records could be designed to also allow this, without having to opt in or compromising name checking, but for that we need the required fields and optional fields to be fed in as distinct arguments.
```nix
record {
  requiredFields = <...>;
  optionalFields = <...>;
}
```
That's probably the only way to assess the validity of a record's set of attribute names without having to evaluate any `mkField` declarations.
By having to evaluate as few as possible parts of the declaration, we preserve the most laziness.

Conversely, if we only have a `fields` attr, we need to be strict in the individual `mkField` declarations to find a `.optional` attribute, and we set our users up for slightly worse performance and robustness. I don't see any reasonable way in which the idea of this split could be retrofitted to modules.
