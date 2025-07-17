From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Thu, 17 Jul 2025 04:20:22 +0000
Message-ID: <412029.c3082438918@nixpkgs.nixlore.dev>
In-Reply-To: <412029@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#issuecomment-3082438918
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I apologize for the additional bike shedding, but I have concerns on how this would be incorporated into modules. I assume that, in order to abide by [RFC42](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md), every module would have to implement their own little abstraction over kdl. Wouldn't that be a bit of an issue, considering that nix attrsets tend to be a little incompatible / ambiguous with kdl syntax?

An example of this would be adding properties to a node; Intuitively I would think of doing something like:

```nix
input = {
  name = {
    prop1 = "foo";
    prop2 = "bar";
  };
};
```

Problem is, how do we know whether this is properties or two embedded nodes here?

I don't think we can expect consumers of the module to bind `kdl = pkgs.formats.kdl {}` in their own files in order to just use `lib.node`, as that would be unwiedly and go against the abstraction provided by the module system. I'm unsure how this could be implemented, or if there should be a written standard on it in the documentation, but I do think that this is something that needs to be addressed before the PR gets merged.

EDIT: Could this perhaps be a helper `lib` function? I'm not sure how the implementation could look like, but ideally it would take a simple nix attrset (eg. coming from `cfg.settings`), and allow generating a kdl document based on some flags to remove the ambiguity.
