From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.11.8 -> 0.11.9, exclude ty crate tests
Date: Fri, 09 May 2025 21:15:29 +0000
Message-ID: <405660.c2867891863@nixpkgs.nixlore.dev>
In-Reply-To: <405660@nixpkgs.nixlore.dev>
References: <405660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405660#issuecomment-2867891863
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Changelog: https://github.com/astral-sh/ruff/releases/tag/0.11.9 Diff: [astral-sh/ruff@0.11.8...0.11.9](https://github.com/astral-sh/ruff/compare/0.11.8...0.11.9)
> 
> In addition to updating ruff, the "experimental" crate is now renamed `ty`, and the tests now compile on Darwin. A release is likely upcoming on the 16th May. Considering that `ty` will likely find its place into nixpkgs soon (see #405281), perhaps we should take this chance to add a change into this PR that only compiles `ruff` during the build phase, and tests all crates with a `ruff` prefix during the check phase. The `ty` packages could take over testing the `ty` crates.
> 
> @GaetanLepage @figsoda any opinions on this? I've enabled building and testing the entire `ruff` monorepo at this moment (Basically the spiritual successor of #390409). Note that the `ty` repo uses a submodule to reference the `ruff` monorepo, so the `ruff` releases are not in sync with it.
> ## Things done
> 
>     * Built on platform(s)
>       
>       * [ ]  x86_64-linux
>       * [ ]  aarch64-linux
>       * [ ]  x86_64-darwin
>       * [x]  aarch64-darwin
> 
>     * For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
>       
>       * [ ]  `sandbox = relaxed`
>       * [ ]  `sandbox = true`
> 
>     * [ ]  Tested, as applicable:
>       
>       * [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
>       * and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
>       * or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
>       * made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
> 
>     * [x]  Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> 
>     * [ ]  Tested basic functionality of all binary files (usually in `./result/bin/`)
> 
>     * [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
>       
>       * [ ]  (Package updates) Added a release notes entry if the change is major or breaking
>       * [ ]  (Module updates) Added a release notes entry if the change is significant
>       * [ ]  (Module addition) Added a release notes entry if adding a new NixOS module
> 
>     * [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
> 
> 
> Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).

Thanks for looking into this.
If `ty` is supposed to be a self-contained package, then sure, we should not bother building and testing it in the `ruff` package. (Except if it adds some features to `ruff` itself).
