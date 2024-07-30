From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Tue, 30 Jul 2024 01:36:01 +0000
Message-ID: <270372.c2257293123@nixpkgs.nixlore.dev>
In-Reply-To: <270372@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2257293123
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## Description of changes
> 
> From the [project](https://github.com/Nexus-Mods/NexusMods.App):
> 
> > a mod installer, creator and manager for all your popular games
> 
> Closes #270358.
> 
> Name recommended by @erri120 [#270372 (comment)](https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2147052607).
> 
> Replaces the `7zz` binary executable included with the upstream project for safety and reproducibility.
> 
> Requires an `enableUnfree = true` override to support RAR format mods.
> 
> Disables tests marked as requiring networking (actually requiring Nexus Mods API key according to [Nexus-Mods/NexusMods.App#1222 (comment)](https://github.com/Nexus-Mods/NexusMods.App/pull/1222#issuecomment-2060687094)), and one other tests which requires networking.
> ## To do
> 
>     * [x]  Adapt [upstream build instructions](https://github.com/Nexus-Mods/NexusMods.App/blob/main/.github/workflows/build-linux-pupnet.yaml)
> 
>     * [x]  Run upstream tests successfully
> 
>     * [x]  Fix [desktop entries](https://github.com/NixOS/nixpkgs/pull/270372#issuecomment-2056721955)
> 
>     * [x]  Verify app use:
>       
>       * [x]  Nexus Mods login
>       * [x]  Detects supported games (tested with Skyrim Special Edition)
>       * [x]  Installs mods
>       * [x]  Runs mods (_some_ mods load; [issue](https://github.com/Nexus-Mods/NexusMods.App/issues/1303))
> 
>     * [ ]  (Optional) [Specify `NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR=1`](https://github.com/Nexus-Mods/NexusMods.App/issues/1306#issuecomment-2095755699) once the next release is out
> 
> 
> ## Things done
> 
>     * Built on platform(s)
>       
>       * [x]  x86_64-linux
>       * [ ]  aarch64-linux
>       * [ ]  x86_64-darwin
>       * [ ]  aarch64-darwin
> 
>     * For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
>       
>       * [ ]  `sandbox = relaxed`
>       * [ ]  `sandbox = true`
> 
>     * [ ]  Tested, as applicable:
>       
>       * [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
>       * and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
>       * or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
>       * made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
> 
>     * [x]  Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
> 
>     * [ ]  Tested basic functionality of all binary files (usually in `./result/bin/`)
> 
>     * [23.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) (or backporting [23.05 Release notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md))
>       
>       * [ ]  (Package updates) Added a release notes entry if the change is major or breaking
>       * [ ]  (Module updates) Added a release notes entry if the change is significant
>       * [ ]  (Module addition) Added a release notes entry if adding a new NixOS module
> 
>     * [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
> 
> 
> ### Priorities
> 
> Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).

0.5.3 is out. So I assume we can do ``NEXUSMODS_APP_USE_SYSTEM_EXTRACTOR`` now right?
