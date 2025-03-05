From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] noBrokenSymlinks: check for unreadable symlinks
Date: Wed, 05 Mar 2025 05:10:12 +0000
Message-ID: <380683.c2699857245@nixpkgs.nixlore.dev>
In-Reply-To: <380683@nixpkgs.nixlore.dev>
References: <380683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380683#issuecomment-2699857245
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Excellent questions!

> So far, what I have locally is a new `tests.stdenv.hooks.no-broken-symlinks.supported` attrset, containing just the subset of those tests that aren't broken on the current system. Will that work okay, or does it need to be a full derivation like [`tests.cc-wrapper.supported`](https://github.com/NixOS/nixpkgs/blob/6e15303353a1a3977447c6c26a9b9c8cadab13d5/pkgs/test/default.nix#L62-L73)?

Having an attribute set is fine -- it doesn't need to be a full derivation. I think people running tests are either using some combination of `nix-eval-jobs` and `nix build` to handle building the entirety of an attribute set, or `nix-build -A` because it already handles that.

> One thing I'm still not clear on from the documentation (which might just mean I don't know what docs I should be looking at) is whether there's any particular structure to `tests` that any of the tooling is expecting.

As far as I'm aware, there's no particular structure expected. That said, I've not done a survey of tools to figure out if any of them make any assumptions, and I'm not aware of any tools specific to `tests`.

> I'm currently leaving all the individual tests available under `tests.stdenv.hooks.no-broken-symlinks` in an attempt to maintain backwards compatibility, but could that actually cause problems instead since not all those tests are runnable?

Yep! If someone were to want to build the tests for `stdenv`'s setup hooks, they might try to run

```bash
nix-build -A tests.stdenv.hooks
```

Unfortunately, I think the current approach would cause that to fail since some of the attributes under `tests.stdenv.hooks.no-broken-symlinks` won't build.

Feel free to re-organize the test file however makes most sense -- I'd suggest doing something like

```nix
{stdenv, etc, ...}: # callPackage arguments
let
  inherit (lib.attrsets) optionalAttrs recurseIntoAttrs;
  inherit (stdenv.hostPlatform) isLinux isDarwin;
  # test utility functions, etc.
in
# Common tests
recurseIntoAttrs {
  blah = mkTestWhichWhichWorksOnEverything {};
}
# Linux-specific tests
// optionalAttrs isLinux {
  linuxFoo = mkTestWhichWorksOnLinux {};
}
# Darwin-specific tests
// optionalAttrs isDarwin {
  darwinBar = mkTestWhichWorksOnDarwin {};
}
```

> Also, while `tests.stdenv.hooks` is marked with `recurseIntoAttrs`, `[…].no-broken-symlinks` isn't. Should the `supported` attrset be flagged that way? Everything else under `[…].hooks` is a single derivation, so I don't really have anything to compare against.

Ah, `recurseIntoAttrs`...

As I understand it, every attribute set which contains derivations (including transitively) should have `recurseIntoAttrs` applied to it, so yes, `no-broken-symlinks` should have `recurseIntoAttrs` applied to it. It's used in a few places, like Nix[^1], `nix-eval-jobs`[^2], and even Nixpkgs[^3], mostly to figure out whether to continue recursing (setting `recurseForDerivations = false` is a handy way to prevent infinitely recursing into a self-referential child attribute).

Likewise, if you were to make an attribute set nested within `no-broken-symlinks` which contained derivations, it too should have `recurseIntoAttrs` applied to it.

Please let me know if that helps or you have any more questions!

[^1]: https://github.com/NixOS/nix/blob/2c1447b7f2ed523631471b9a232b462d5e7fb075/src/libexpr/get-drvs.cc#L388

[^2]: https://github.com/nix-community/nix-eval-jobs/blob/4b392b284877d203ae262e16af269f702df036bc/src/worker.cc#L262

[^3]: https://github.com/NixOS/nixpkgs/blob/d325772e9e7213ee7e003dba641e664899c7b790/pkgs/top-level/release-lib.nix#L169-L177
