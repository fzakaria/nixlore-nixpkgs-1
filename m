From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Implicit attribute defaults/overrides inside package definition
Date: Fri, 19 Jan 2024 19:54:59 +0000
Message-ID: <273534.c1901022297@nixpkgs.nixlore.dev>
In-Reply-To: <273534@nixpkgs.nixlore.dev>
References: <273534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273534#issuecomment-1901022297
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This also has issues, the primary one being that overrides aren't stable anymore and are even less intuitive as you'd have to override i.e. `ffmpeg_5 = ffmpeg_6;`.

:warning: It would be really great if we could keep version numbers out of the attrnames.  You've pointed out one of the problems this causes; there are lots of others.  This frequently causes my local overlays to be silently ignored after a rebase -- `wlroots` is the worst offender.

### Analogy to multi-platform packages

This has close parallels with how we handle platforms.  We don't have separate toplevel `ffmpeg_x86-linux` and `ffmpeg_aarch64-linux` attributes -- instead, `ffmpeg` is a "spliced"[^1] collection of packages, one for each platform.

**We should do the same thing with versions.**  Each top level attribute should be not a single package (which hasn't been true since `__spliced` was added) but rather a collection of all available versions of that package.

Version overrides then become straightforward: you simply delete from the `__versions` set any versions you know won't work with your package.  This is better-behaved in the case of layered overrides: unlike replacements, **deletions commute with each other, so you get the same result regardless of the order in which you apply the overrides.**

### Proof of Concept

I have a prototype [here](https://github.com/amjoseph-nixpkgs/nixpkgs/tree/pr/__versions) but it's nowhere near PR-ready.  I developed it against `gcc`, since that is by far the gnarliest case of multiversioned packaging in nixpkgs.  Some repl to give an idea of what it feels like:
```
nix-repl> gcc
«derivation /nix/store/20z7kwqc1fp8v4fmmm1p9jmvig3r6cys-gcc-wrapper-13.2.0.drv»

nix-repl> gcc.__versions.best
«derivation /nix/store/20z7kwqc1fp8v4fmmm1p9jmvig3r6cys-gcc-wrapper-13.2.0.drv»

nix-repl> gcc.version
"13.2.0"

nix-repl> builtins.attrNames gcc.__versions
[ "10.5.0" "11.4.0" "12.3.0" "13.2.0" "4.8.5" "4.9.4" "6.5.0" "7.5.0" "8.5.0" "9.5.0" "__unfix__" "best" "extends" "require" "unstable" ]

nix-repl> gcc.__versions.require "<10"
«derivation /nix/store/xc0hx0ijajgxjvdlrv9k92xlwfvrbb2b-gcc-wrapper-9.5.0.drv»

nix-repl> (gcc.__versions.require "<10").version
"9.5.0"

nix-repl> (gcc.__versions.require "<10").__versions.best.version
"9.5.0"
```
Notice how there is a reference cycle `pkg.__versions.best.__versions.best`... so you can always get a reference to the version-set from any of its members and vice-versa.

### Highlight commits in the PoC

- [`lib.versions.makeVersioned`](https://github.com/NixOS/nixpkgs/commit/236f2bc1e413ca2379af2f6c1aad45b5d4c14424), where the magic happens.  This is just an early draft; there are several issues that need to be fixed but all of them seem straightforward.
  - Note in particular the `__versions.unstable` attribute, which generalizes `pkgs.default-gcc-version` into a mechanism that can be applied to any package instead of just gcc.
- [Conversion of `pkgs/development/compilers/gcc` to `__versions` style](https://github.com/NixOS/nixpkgs/commit/1daaff8b04fda0f38ad47a4789e602f9415c4146), which was easier than I expected.
- [what `all-packages.nix` looks like after converting `gcc`](https://github.com/NixOS/nixpkgs/commit/72d60867e27af3b7de826bdafa90e2ec8c800a68).  The remaining `gcc${version}` attributes are for legacy compatibility; they should then be inlined at their point of use, allowing to move the primary `pkgs.gcc` attribute out of `all-packages.nix` and into `pkgs/by-name`.

The main thing that's missing is that `.overrideAttrs` on a multiversion package needs to apply the override to every version, not just the `best` version.

### Status

I have a bunch of other nix-related projects that are close to the finish line so unfortunately I am not going to be able to finish this in the next month or two.  If anybody wants to steal this idea and run with it more power to them; otherwise I'll come back to it in the spring.

[^1]: I am one of the loudest complainers when it comes to issues caused by `__spliced`, but those problems come from two aspects which don't apply to `__versions`: (a) the "unspliced packages" optimization turned into a huge footgun and (b) when splicing was added we tried to keep the old `buildInputs`/`nativeBuildInputs` interface for `stdenv.mkDerivation` instead of having a single `deps` attribute with package authors projecting out the desired element of `__spliced`.
