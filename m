From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] lib.mkOptions: allow arbitrary option metadata
Date: Wed, 11 Sep 2024 15:20:58 +0000
Message-ID: <341199.c2343978286@nixpkgs.nixlore.dev>
In-Reply-To: <341199@nixpkgs.nixlore.dev>
References: <341199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341199#issuecomment-2343978286
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good direction.
I've previously proposed something highly similar, but didn't get around to building it:
- https://github.com/NixOS/nixpkgs/issues/305741
  - also solving https://github.com/NixOS/nixpkgs/issues/257300

I'm a little concerned with the UX here because the attribute names won't be checked, or the values for that matter.
Perhaps we should typecheck these, and reject unknown/typo ones?
Performance won't be a problem as they don't need to be part of the main evaluation, ie that of `config`.

For it to remain extensible, the type checking would have to added as part of `evalModules`, which adds various "runtime" information to the options (such as `value`) and has access to the `_module` option namespace that we can use for declaring these types.
It only needs to say something like `{ meta = mapAttrs (checkOptionMeta config) opt.meta; }` somewhere, where `checkOptionMeta = config: name: value: if config?_module.metaTypes.${name} then ... else throw ...;`.

Or would could remove the `mapAttrs` and make `_module.metaType` a `types.lazyAttrsOf types.optionType` containing a [record](https://github.com/NixOS/nixpkgs/pull/334680), taking care of the merge functionality as well.

I think we'll also want to propagate the type information from a module evaluation to all the contained types. We already propagate context like the option prefix, so this would have to follow that pattern. I don't know if this makes the evaluation significantly more expensive. I guess this is the tricky part then.
