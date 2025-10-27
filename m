From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 27 Oct 2025 02:38:08 +0000
Message-ID: <422272.c3449282748@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3449282748
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With submodules you can have fairly useful recursive types, where a sub-option or freeformType re-uses an outer type recursively. E.g.: https://github.com/nix-community/nixvim/blob/ecb75f49d10fe2823b0822e4e95e53f80e426742/docs/modules/page.nix#L12-L23

This is an interesting type. But it's not the type of recursive type I was talking about because it doesn't infinitely recurse in `getSubOptions`, it just has an infinite amount of options to document unless you break option collection. This type does disprove what I said in my other comment about the `recursivePayload` type though, since I claimed there that this sort of infinitely-nested-options isn't useful.

> Given `getSubOptions` is primarily intended as a way for documentation to get sub-options (or at least, a representation of the sub-options suitable for documentation), I'm not sure the distinction you're drawing is especially useful. The docs walking the option tree forever is the main infinite recursion scenario I'm concerned about.

If you write something that produces an infinite tree of options, then it's not unreasonable to expect you to break that infinite series of options with something like `visible = "shallow"`. Producing an infinite sea of options is not very common, but producing an infinite recursive type is something that keeps happening. My concern with this PR is being able to produce documentation for options that are not currently documented today, without causing infinite recursion on infinite types (types which, notably, don't actually contain any submodules).

It's certainly possible that someone has, out of tree, written something that would produce an infinite sea of options except it uses `either`, and so they didn't write `visible = "shallow"` since they weren't getting the options documented anyway, but I'd expect that to be rather rare if it exists at all, and such a type really should have `visible = "shallow"` anyway because without that, the code is expressing the intent that it document an infinite amount of options.

> I don't think `either'` is a good name, though. Perhaps `eitherRec` or `recursiveEither` better convey its purpose.

What exactly do you think the purpose here is? Because the options that aren't being documented today, that this PR aims to produce documentation for, they _aren't recursive_. That's the thing, `either` is breaking documentation on _finite_ types because it doesn't want to recurse infinitely in order to prove that an infinite type doesn't contain a submodule. This PR fixes _most_ of those options, and the remaining ones are still not recursive, they just do something like `either someSubmodule (attrsOf someSubmodule)`. The fact that these types are finite is exactly why I don't want to force users to call some `eitherRec` type to get them documented, why I want `either` to just work. And my suggested `either'` is just "we can't fix `either` enough to work for all finite options, so if you notice your option isn't getting documented, try using `either'` instead" (and within nixpkgs it's just the `tor` submodule that would use this). Ideally we'd flip this around and make `either` work for everything and say "use `either'` for infinite types that don't have submodules", but that would break all out-of-tree infinite types.

For the options that this PR has to fix because their documentation doesn't evaluate correctly, I'd wager the module authors didn't even realize those options weren't being documented. If we move ahead with a plan that requires users to switch to some alternative `either` variant for finite types to make documentation work, then we'll still have a bunch of undocumented options because people won't realize they need it.
