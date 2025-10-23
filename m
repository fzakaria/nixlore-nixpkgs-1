From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Thu, 23 Oct 2025 08:18:59 +0000
Message-ID: <422272.c3435690876@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3435690876
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does it stop traversing and at what point?

The logic here only controls one step of the traversal. So the answer is that it will stop traversing as soon as it hits a child of `either` that is not itself `submodule` or `either`.

In your example `moduleOrSelf` type, it's true that it wouldn't fail to generate docs prior to this PR, but the type itself is already broken, because what it will do is recurse infinitely the moment you assign something other than an attrset, function, or path to the option. If you have
```nix
{
    options.someOpt = mkOption {
        type = moduleOrSelf;
    };
    config.someOpt = [ "foo" ];
}
```
This will end up recursing infinitely as the `check` function for the first nested `submodule` type fails, and so it falls back to the second type, which recurses and attempts the `submodule` again, etc. So the fact that this change will cause documentation generation to fail on this type doesn't matter, since the type is already broken.

> because we can't know what types are composed using `either` in the wider ecosystem

This argument here is precisely why I went with the limited approach of only recursing when it's provably safe to do so, instead of unconditionally recursing and simply fixing all 26 infinite types in nixpkgs. Limiting the recursion to nested `either` and `submodule` types is provably safe because you cannot build an infinite type out of just those two without already being broken. As I said before, any infinite type that's actually usable and correct requires some container type in the infinite recursion (e.g. a list or attrset).

> How does it handle `either submoduleA submoduleB` (with overlapping / non-overlapping options)

I believe the answer is that the option definition from `submoduleA` will win, though it's been a while at this point since I worked through that logic. This PR uses `recursiveUpdateUntil` to merge the subOptions from both types and it orders the update such that the first type "wins" conflicts.

> We can try to push this idea forward if you added some more tests, that ensure this is a non-breaking change.

What sort of tests are you envisioning?

---

Something I did talk about in an [earlier comment](#issuecomment-3044516586) is that if you have a type that looks like
```nix
types.either (submodule {
  options.bar = mkOption {
    type = types.str;
    description = "A string option in the submodule.";
  };
}) (listOf (submodule {
  options.bar = mkOption {
    type = types.str;
    description = "A string option in the listOf submodule.";
  };
}))
```
then we should be able to generate docs for both of these, but we'll actually only generate them for one of them, and that's because the `listOf` `getSubOptions` looks like
```nix
getSubOptions = prefix: elemType.getSubOptions (prefix ++ [ "*" ]);
```
If instead we do
```nix
listOf = {
  …
  getSubOptions = prefix: { "*" = elemType.getSubOptions (prefix ++ [ "*" ]); };
};
attrsWith = {
  …
  getSubOptions = prefix: { "<${placeholder}>" = elemType.getSubOptions (prefix ++ [ "<${placeholder}>" ]); };
};
```
Then doing `either submoduleFoo (listOf submoduleFoo)` or `either submoduleFoo (attrsOf submoduleFoo)` will generate option documentations for both versions. I haven't made that change in this PR largely because we'd have to update `nixos-option` to understand this as well, and it might impact any third-party implementations of something like `nixos-option` (e.g. I actually have my own `nixos-option` implementation I wrote years ago and it would be affected by the change I'm proposing). So I'm inclined to make that change as a separate PR after we're done dealing with this one.
