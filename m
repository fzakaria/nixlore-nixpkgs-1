From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.getOptionalAttrs: init
Date: Tue, 26 Mar 2024 23:35:24 +0000
Message-ID: <269586.c2021647765@nixpkgs.nixlore.dev>
In-Reply-To: <269586@nixpkgs.nixlore.dev>
References: <269586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-2021647765
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for spending time reading the hyperlinked PRs.

> Re [#269586 (comment)](https://github.com/NixOS/nixpkgs/pull/269586#issuecomment-1826768072):
> 
> > I also find it useful when trying to implement the support for multiple VSCode extension registries (#121583).
> 
> https://github.com/NixOS/nixpkgs/blob/5817f71d00b2a90f8924224f167e1867f768bca8/pkgs/applications/editors/vscode/extension-registries/commons/modifiers/cookrefs.nix#L37
> 
> There you can just do this instead:
> 
> ```nix
> { inherit (ref) description homepage"; }
> ```
> 

You're right. I cannot recall why I did it that way back then.

> > It's used inside the definition of `lib.extendDerivation'` introduced in #269785
> 
> https://github.com/NixOS/nixpkgs/blob/87c9a091537a4473d2dd115066ac8c304aece202/lib/customisation.nix#L457-L458
> 
> That's a better use case.
> 

Thank you.

> I guess the problem is really that we have two ways to represent a set of strings. On one hand there's `List String` (`[ "a" "b" "c" ]`), which has the problem that it doesn't allow efficient operations.
> 
> On the other hand there's `Map String Any` (`{ a = null; b = null; c = null; }`) which has the problem that it has unnecessary values, so it's annoying to construct.
> 
> Here's an idea for an alternative: Let's have a function that allows easily constructing an attribute set from a list of strings:
> 
> ```nix
> nullAttrs = attrs: genAttrs attrs (_: null)
> ```
> 
> This way
> 
> ```nix
> getExistingAttrs names attrs
> ==
> intersectAttrs (nullAttrs names) attrs
> ```
> 
> This also makes it clear that if you have multiple such calls, the `nullAttrs` call can be shared between them, whereas with `getExistingAttrs` it can't.
> 

I'm haven't dug into the C++ implementation of Nix Language lists and attribute sets yet. So the point is, `lib.intersectLists` is slow (operating two linked lists with $O(n \log n)$ or even $O(n^2)$ time complexity), and `builtins.intersectAttrs` is so fast that constructing an attribute set of `null`s is worth it. Is that right?

If the recommended way to implement is,

```nix
names: intersectAttrs (nullAttrs name)
```

it would be better to interpolate `builtins.intersectAttrs` into `lib` as `lib.attrsets.intersectAttrs`.
