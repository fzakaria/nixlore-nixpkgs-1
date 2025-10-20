From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Mon, 20 Oct 2025 20:47:10 +0000
Message-ID: <422272.c3423666158@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3423666158
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @hsjobeki
> 
> > Even before this PR either was already broken on recursive types
> 
> And I'm not sure why you said "Even before this PR", as this PR doesn't introduce any new brokenness. 

Hm i think i phrased this wrong. Given that `either` as you phrased it: *is key to recursive types* for finite values, this means the type might be infinite; we cannot really make good assumptions (unless and please correct me if i am wrong here ;) ) about an *abort* criteria when to terminate a potential tree-walk. This is what i referred to as `broken` behavior; and which might be the reason nobody has implemented `getSubOptions` for `either` yet.

For documentation generation in nixpkgs `optionAttrSetToDocList` is used; which internally traverses options via `getSubOptions`.
I didn't follow closely why we need to implement `substSubModules` and `getSubModules`  (I guess this might be a good idea potentially)
Seems we lack enough testing of the either type :/ because that would change behavior. 
Have you seen: `mergeOptionDecls` and `fixupOptionType` on that? I somehow struggle in my head how these three changes effect each other.

I'll try to start with some reasoning on `getSubOptions`:

Given the traversal function:
```nix
          getSubOptions =
            prefix:
            lib.recursiveUpdateUntil
              (
                _: a: b:
                lib.isOption a || lib.isOption b
              )
              (optionalAttrs (isEitherOrSubmodule t2) (t2.getSubOptions prefix))
              (optionalAttrs (isEitherOrSubmodule t1) (t1.getSubOptions prefix));
```

I have some questions:

- How does it stop traversing and at what point?

For example
```
  moduleOrSelf = types.either (submodule {
    options.bar = mkOption {
      type = types.str;
      description = "A string option inside the submodule.";
    };
  }) (moduleOrSelf) // {
    description = "Either a submodule or an attribute set of that.";
  };
```

This would not fail to generate docs prior to this change.
This would make this PR a breaking change to `lib` - because we can't know what types are composed using `either` in the wider ecosystem. Does that sound reasonable? Or am I being overly cautious?

- How does it handle `either submoduleA submoduleB` (with overlapping / non-overlapping options)
(Yes i saw your comment in the description; this might fall in the area that is underspecified / not tested of the module system)

For example

```nix
  types.either (submodule {
    options.bar = mkOption {
      type = types.str;
      description = "A string option inside the submodule.";
    };
    options.conflict = mkOption {
      type = types.str;
      description = "A string option inside the submodule.";
    };
  }) (submodule {
    options.foo = mkOption {
      type = types.str;
      description = "A string option inside the submodule.";
    };
    options.conflict = mkOption {
      type = types.int;
      description = "An integer option inside the submodule.";
    };
  });
```

It would probably show *slightly* wrong docs (as figured from testing), which is maybe better than currently - no docs.
So from that standpoint i tend to support this PR. We can try to push this idea forward if you added some more tests, that ensure this is a non-breaking change.

On the counterside merging options using `recursiveUpdate` could probably lead to suprises.
