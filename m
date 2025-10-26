From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Sun, 26 Oct 2025 09:39:00 +0000
Message-ID: <422272.c3448273485@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3448273485
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hsjobeki

> To make it non-breaking i would expect something like this to pass:
>
> ```nix
>   recursivePayload =
>     (types.either (submodule {
>       options.child = mkOption {
>         type = types.either recursivePayload (types.nullOr types.str);
>         description = "A string option inside the submodule.";
>       };
>       options.payload = mkOption {
>         type = types.either recursivePayload (types.nullOr types.str);
>         description = "A string option inside the submodule.";
>       };
>     }) types.str)
>     // {
>       description = "recursivePayload";
>     };
> ```
What would you actually expect for generated documentation for a type like this? Because it looks to me like generating documentation for this type should produce an infinite amount of docs, as it needs to document not just `child`, but `child.child`, and `child.child.child`, and `child.child.child.child`, and `child.child.child.child.child`, etc.

This type is not the sort of infinite type we've been talking about so far. This type is not going to hit a recursion loop when evaluating `getSubOptions`, but I would expect documentation generation to end up trying to walk the option tree forever. I don't think this sort of breakage is particularly useful to talk about, because a type like this is not of any practical use so I wouldn't expect to hit it, and because the way in which this is broken is still broken if we remove `either` and write this like
```nix
recursivePayload =
  types.submodule {
    options.child = mkOption {
      type = recursivePayload;
      description = "An option inside the submodule.";
    };
  };
```
This type here is like the previous one in that `getSubOptions` will evaluate just fine, but generating documentation for it will end up trying to generate infinitely nested children.

The closest thing I've seen to this in practice instead looks like
```nix
options.someOpt = mkOption {
  type = let
    submoduleType = submodule {
      options.child = mkOption {
        type = types.str;
        description = "A string option inside the submodule.";
      };
    };
  in types.either submoduleType (attrsOf submoduleType);
  description = "Option that's a submodule or attrsOf that submodule.";
};
```
And this type isn't recursie. Also today this type won't generate any docs for `child` at all, with this PR it will generate docs for `someOption.child`, and we're still missing `someOption.<name>.child` (and this type is the reason why I'm tempted to add an `either'` that recurses unconditionally, so this type can use that and get docs for both `someOption.child` and `someOption.<name>.child`.
