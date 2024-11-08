From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/40] cargo: add curl-sys build script override to hooks
Date: Fri, 08 Nov 2024 05:10:55 +0000
Message-ID: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an initial POC of an idea I had to ensure that Rust programs that depend on the `curl-sys` crate link against our curl instead  of building a vendored version. I learned about [the possibility to override a build script](https://doc.rust-lang.org/cargo/reference/build-scripts.html#overriding-build-scripts) and wondered if we can make it so that `curl-sys` is always overridden to link against our libcurl.

This seems to work, at least for projects built using the cargo hooks. It has the following properties:

1. It will cause packages to break if libcurl was being vendored before. (I'll do my best to fix packages as I find them if this PR moves forward.)
2. It means we can clean up on Linux the inclusion of `curl.dev` in nativeBuildInputs, which used to be necessary so that the `curl-sys` build script can find our curl using pkg-config. It was confusing also to me which version of `curl.dev` was needed during cross-compilation.
3. We also no longer need to patch any projects that had enabled the `static-curl` feature (such as zellij in 0.41.0) since we completely replace the build script.

I believe this is the best way to handle `curl-sys`, since it does not contain any environment variables to guarantee that we do not use vendored libcurl, and the crate owner [suggests this method](https://github.com/alexcrichton/curl-rust/pull/192).

I was also floating around the idea of using this approach for other -sys crates: even if some of them have environment variable overrides or ways to specify dependencies using pkg-config, since those are quite bespoke and can be complex, but I'm not sure it's a good idea yet. One downside of this approach is that any crate with a build script that does more than selecting a library to link might still need to run. Some examples:

1. openssl-sys conditionally links against openssl only if the unstable_boringssl feature is disabled.
2. some crates can also generate bindings against whichever system library we provide through rust-bindgen, which feels like it would be nice to run.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) (or backporting [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) and [24.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/354399
base-commit: 9d10d593cfc71424536df07a09329331daa502a6
