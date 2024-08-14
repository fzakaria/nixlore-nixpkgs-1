From: "obi1kenobi" <obi1kenobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-semver-checks: 0.33.0 -> 0.33.0-unstable-2024-08-04
Date: Wed, 14 Aug 2024 20:22:59 +0000
Message-ID: <334394.c2289806642@nixpkgs.nixlore.dev>
In-Reply-To: <334394@nixpkgs.nixlore.dev>
References: <334394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334394#issuecomment-2289806642
X-GitHub-Login: obi1kenobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the fantastic software @obi1kenobi 💜

Thank you 😊

> I don’t think there’s anything in particular that would help Nixpkgs beyond the usual good practices – regular releases with CI assurance that keep on top of new compiler and dependency versions. Anything that’s published via GitHub releases is something we can create automatic update PRs on our end for.

Nice, good to know! `cargo-semver-checks` is always released only via GitHub Actions and comes with a tag and GitHub release entry, so it should be a good candidate for automation.

> If I had to make a suggestion, it would be to test with the latest nightly compiler in your CI (in addition to your MSRV, of course).

This is a bit complicated.

Latest nightly doesn't always pass because the underlying rustdoc JSON format often has breaking changes. Adding support for new formats requires new nightly first, then a new `rustdoc-types` release (which I don't control and which might be delayed by days/weeks), then new `trustfall-rustdoc-adapter` and `trustfall-rustdoc` releases (which I do control) and finally a PR in `cargo-semver-checks` like this one: https://github.com/obi1kenobi/cargo-semver-checks/pull/852/files

I also think that my automation that auto-applies `cargo update` weekly might have applied the `time` dependency upgrade before I noticed it caused breakage. It fixed `HEAD` automatically, but I didn't know the prior release had issues since [the (also automated) process for adding new Rust releases to the CI matrix](https://github.com/obi1kenobi/cargo-semver-checks/blob/main/.github/workflows/add_new_rust_to_matrix.yml) added 1.80 successfully just a few days prior and nothing seemed to break.

I'm hoping situations like Rust 1.80 + time are quite rare and might not be worth adding more automation around _at this time_. If we get more than one of these per year, I'll revisit and add even more testing, like "does the latest-release tag still build on all its stated supported Rust versions".

> (Well, if you could fix the `detects_target_dependencies` test depending on the network that would be great too, but we’re used to disabling tests that require network access!)

Unfortunately I think what's using the network there is `cargo`, not `cargo-semver-checks`, so it's not an easy fix.

To avoid the network call:
- We'd need the relevant `async-std` version and its dependencies to be part of cargo's cache already.
- We'd need that crate's lockfile to be checked in.

I can do the latter. The former sounds like we need to tweak the Nixpkgs build step, and I'm not sure how to do that.

Also not particularly sure if it's worth doing — I doubt that test can be broken unless you do extensive source-level patching of `cargo-semver-checks` which I don't think Nixpkgs is likely to need anytime soon.

***

As an aside, I'm surprised to see these two tests get disabled on account of needing a nightly feature:
https://github.com/NixOS/nixpkgs/pull/334394/files#diff-d2b351bdb69433869ad57b52513b4b8972d754a86658fbcca2e46b960876c2d9R39-R41

I don't think any of our tests require nightly, and in fact our CI runs all tests on all supported Rust versions. So, maybe worth another look at some point?
