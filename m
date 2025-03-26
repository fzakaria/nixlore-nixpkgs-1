From: "maxheld83" <maxheld83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: improve Package setup hooks
Date: Wed, 26 Mar 2025 20:38:48 +0000
Message-ID: <393496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393496
X-GitHub-Login: maxheld83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I was looking for an idiomatic way to set a writable home directory for a package, which needed that at runtime (for some cache).

I eventually came across [`writable-tmpdir-as-home.sh`](https://nixos.org/manual/nixpkgs/stable/#writable-tmpdir-as-home.sh), which seemed like the solution, but was terribly confused about the whole package setup hooks documentation.

I'm a 3-month nix noob, **so it's very possible that any or all of the below is due to my low understanding of nix**, please close in that case.

In particular, I did not understand:

- how and where to *run* `writable-tmpdir-as-home.sh`. @onemoresuza and @rhendric over [at discourse](https://discourse.nixos.org/t/temporary-writable-directory-for-builds/34907/10?u=maxheld83) were kind enough to point me to [`<nixpkgs>.writableTmpDirAsHomeHook`](https://search.nixos.org/packages?channel=24.11&show=writableTmpDirAsHomeHook&from=0&size=50&sort=relevance&type=packages&query=writableTmpDirAsHomeHook).
  But **it would have never occurred to me that I can just use it right from `<nixpkgs>` (because it's *not* a package, right?)**.
  From other docs, I was only aware that there is such a thing as `stdenv`, `builtins` and `pkgs.lib` for "helpers" like these.
  The docs go on to say that "let’s cover some setup hooks that are part of Nixpkgs default stdenv" -- but they're not actually in stdenv, like `stdenv.mkDerivation`, but at the root of nixpkgs.
- > The most typical use of the setup hook is actually to add other hooks which are then run (i.e. after all the setup hooks) on each dependency.
   I (now) understand what that means, but initially, this was bit of a steep curve as an example. Setting up a writable home or something "static" like that would have been a bit easier.
- The docs conclude with:
    > This means that they are run for every package built using `stdenv.mkDerivation` or when using a custom builder that has source `$stdenv/setup`.
  I am very confused; this seems like hooks are *always* run?
  Which ones? And when? (I'm guessing only the enabled ones in `nativeBuildInputs` and only by downstream dependencies when those are build with `stdenv.mkDerivation?)

### Proposed solution

I'd be happy pitch in a PR for the docs to clarify the above, but I'd need some quick comments on the above questions / guidance, to make sure I'm not making it worse.

### Notify maintainers

Not sure whom to tag for docs ...

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393496
