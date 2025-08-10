From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring all packaging layers into a single fixpoint
Date: Sun, 10 Aug 2025 14:16:22 +0000
Message-ID: <273815.c3172665329@nixpkgs.nixlore.dev>
In-Reply-To: <273815@nixpkgs.nixlore.dev>
References: <273815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-3172665329
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting problem discussed somewhat in
- https://github.com/NixOS/cabal2nix/pull/664

A single package can contain multiple pkg-config modules that expect to be consumed coherently (all coming from the same package)

So when knowing only what the pkg-config requirements are, a solution should involve resolving the pkg-config modules in two steps
1. Translating the required pkg-config modules into Nixpkgs attributes
2. Dependency-injecting those packages as usual

Then the Nix logic for consuming pkg-config deps in a package can use both steps and turn them both into overridable attributes inside the package fixpoint.

Something like:

```nix
self: {
  deps = {
    nix = ...;  # where deps is the equivalent of callPackage injection
  };
  pkgConfigModules = {
    nix-store = self.deps.nix;
    nix-expr = self.deps.nix;
  };
}
```

This way, only a single override on `deps` is needed in order to link against a different `nix`, while allowing the `pkgConfigModules` attribute to be overriden to achieve fine grained overrides as a general mechanism for cases where that's desirable. (Probably not `nix` or most multi-library C++ projects)
