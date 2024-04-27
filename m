From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Single package fixpoint step 2: introduce `mkPackage`
Date: Sat, 27 Apr 2024 15:36:39 +0000
Message-ID: <296769.c2080922178@nixpkgs.nixlore.dev>
In-Reply-To: <296769@nixpkgs.nixlore.dev>
References: <296769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296769#issuecomment-2080922178
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should be very careful to destinguish a package in isolation, which does not care how it is used (e.g. choosing its deps)

I agree. For this it is important that the package presents itself as a function with a stable interface.

Suppose you're packaging `app`, which is a function of `{ stdenv, postgresql }`, but it doesn't work with the default postgresql version in Nixpkgs.
In the current architecture you have two options:
1. make it a function of `{ stdenv, postgresql_12 }`
2. set a default value, `callPackage ../by-name/ap/app/package.nix { postgresql = postgresql_14; }`.

In this situation, (1) is wrong because it chooses its deps, and it's not a stable function this way, because callers need to be aware of the current default version.
However (2) is not desirable; contributors don't want to touch `all-packages.nix`, if they even believe they're allowed to.

With this implementation of the single fixpoint idea, they can preserve the existing function interface, and set a default in the same file - without touching `all-packages.nix`:

`package.nix`:
```nix
{ mkPackageWithDeps, layers }:
mkPackageWithDeps ({ pkgs, stdenv, postgresql, ... }: [
  (layers.derivation { inherit stdenv; })
  (this: old: {
    name = "app";
    deps = old.deps // {
      postgresql = pkgs.postgresql_14;
    };
    setup.buildInputs = [ postgresql ];
  }
])
```

`deps.postgresql` has a default, but its value can still be set with `callPackage ./package.nix { postgresql = ...; }` or `.override`.
It is still a proper function that way, and its signature is stable.
