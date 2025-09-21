From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bring all packaging layers into a single fixpoint
Date: Sun, 21 Sep 2025 19:39:06 +0000
Message-ID: <273815.c3316218327@nixpkgs.nixlore.dev>
In-Reply-To: <273815@nixpkgs.nixlore.dev>
References: <273815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273815#issuecomment-3316218327
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  It does a bit more than aliasing, but that's ok.

Definitely. I've been wondering (and have no answers) whether this could afford a better cross-compilation interface than `make-derivaiton.nix` inputs-sorting:

```nix
{
  deps = { pkgs, buildPackages, ... }: {
    wayland-scanner-native = buildPackages.wayland-scanner;
    wayland-scanner-runtime = pkgs.wayland-scanner;
    # ...
  };
  recipe = deps@{ lib, wayland-scanner-native, wayland-scanner-runtime, ... }: {
    # ...
    postPatch = ''
      substituteInPlace ... ... "${lib.getExe wayland-scanner-native}"
    '';
    inherit deps; # no {nativeB,b}uildInputs, sorting already done, without compromising .override:s
  }
}
```

Side note: A day later I feel quite excited about the `{ deps, ... }: { deps = ... ; }` approach and how it almost keeps the signature of "the callpackage-able" the same as it was, but! NixOS ecosystem suggests the thought, and one cannot just dismiss it, that fixpoints and laziness are a dangerous substance which closes many inspection-visualization-diffing-debugging opportunities, compared to a very dumb but static:

```
{
  deps.wayland-scanner-native = {
    offset = "buildHost";
    path = [ "wayland-scanner" ];
    constraints.version.lessThan = "...";
  };
}
```

> I'm not sure that a flat scope is desirable.

Sorry, wdym by a "flat scope"?

> Otherwise, it seems better to model it as an explicit input:
> ```nix
>   deps = { pkgs, pythonPkgs, ... }: { ... }
> ```

Oh I really like that you brought this example here. Currently, all of our `python3XXPackages` do come with a `pythonPackages = self` attribute, which is what, I assume, you reference in the snippet. I was wondering if we could make it a standard that each "fixpoint" expose a reference to itself, and that our DI declarations may feature `pythonPackages`-relative paths, treating `pythonPackages` as a disjoint "root" in its own right. That instead of a bi-directional but linear chain, `pkgs.python3Packages.subScope.foobar` and `[subScope.newScope, python3Packages.newScope, pkgs.newScope]`, we'd have a `pythonPackages` "domain", distinct from "native" `pkgs`. Numpy's recipe's "name" would no longer be `pkgs.python3XXPackages.numpy`, but `pythonPackages.numpy`.

I'm obsessing about the python example because I strongly suspect that whatever design you pick now may, if the PR is merged, unblock us or restrict us further in one particular use-case that is desperately broken in `makeScope*`s:

- enter out-of-tree repo;
- enter native "package recipes", including a library and CLI tool;
- enter python "package recipes";
- python packages depend on the library, each other, and `python3Packages`;
- native packages depend on each other, and `pkgs`;
- CLI tool also depend on python packages;
- "package recipes" be ready for copy-pasting to Nixpkgs;
- "python packages" not depend on python minor version;

This can be hacked together by crafting a custom `newScope` crossing to a sibling subtree, but it's basically a joke.
