From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nixos-rebuild` does not properly support subattributes
Date: Thu, 22 Aug 2024 08:00:42 +0000
Message-ID: <336082.c2304029174@nixpkgs.nixlore.dev>
In-Reply-To: <336082@nixpkgs.nixlore.dev>
References: <336082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336082#issuecomment-2304029174
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe it was designed this way intentionally, matching the `packages` attribute for instance, though it has to be noted that the same argument does not apply: determining the tree structure of nested attribute sets of packages is expensive, because it requires evaluating all packages.
For configurations, this is not expensive: `(inputs.nixpkgs.lib.nixosSystem { modules = throw "unused"; })._type or null == "configuration"` evaluates to `true`, showing that determining a leaf of the tree of configs only depends on a few files in `nixpkgs` (and not passing a non-existent argument to `nixosSystem`). Not entirely trivial, but very cheap and sufficiently robust that it's generally not a problem for commands like `nix flake show` or `check`.

So in my opinion, this is worth considering as a feature, even if it's not a bug.



> Might need some discussion since hostnames can have periods in them.

One possibility is to preserve the meaning of `foo#bar.baz` to be the hostname `bar.baz`, and only look for nested attributes when a more explicit path syntax is used, such as

`foo#group."system"`

This is a valid path selection in the Nix language, but not a valid hostname, and it feels safe to assume nobody in their right mind uses config names with quotes in them (`"I'm \"confused\"" = nixosSystem ...;`).
It also allows hostnames to be grouped:

`foo#group."system.lan"`
