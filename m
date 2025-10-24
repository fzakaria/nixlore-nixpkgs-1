From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Fri, 24 Oct 2025 14:02:58 +0000
Message-ID: <422272.c3443330872@nixpkgs.nixlore.dev>
In-Reply-To: <422272@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#issuecomment-3443330872
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball for adding tests: It can be seen as some kind of specification.

To make it non-breaking i would expect something like this to pass:

```nix
  recursivePayload =
    (types.either (submodule {
      options.child = mkOption {
        type = types.either recursivePayload (types.nullOr types.str);
        description = "A string option inside the submodule.";
      };
      options.payload = mkOption {
        type = types.either recursivePayload (types.nullOr types.str);
        description = "A string option inside the submodule.";
      };
    }) types.str)
    // {
      description = "recursivePayload";
    };
```

Please add some of the cases you'd expect it to support to: lib/tests/modules.sh

> I believe the only reason `getSubOptions` hasn't been added to `either` is because it is difficult to do so without breaking end-user code that assumes it doesn't need to handle recursion itself.

I think that's a pretty good summary of the problem. 
Since we cannot know know what type-trees exist, should be considered a breaking change in its current form.

We can still decide to merge this. But we must be very clear about that and should consider some alternative solutions before we need to break anyone.

Some ideas from a quick talk with @infinisil today:

1. Track recursion depth and abort once it reaches some `limit` 
2. Keep a doc-index of traversed nodes (by id/name by user), if an id is traversed again, stop and render a doc-reference to the item in the doc-index.
3. Introduce a new either type 

Depending on that we might need to make a clear decision to break potential downstream users.
I think it is reasonable to assume, that at least a few people and/or companies use arbitrary recursive types.
- They often have docs 
- If they don't generate docs, their modules might get used by other people which in turn generate docs. (i.e. disko -> nixos-config -> docs )
