From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] electron_33-bin: mark as insecure because it's EOL, electron-source.electron_33: remove as it's EOL
Date: Fri, 11 Apr 2025 12:14:06 +0000
Message-ID: <397918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397918
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously:
https://github.com/NixOS/nixpkgs/pull/383660
https://github.com/NixOS/nixpkgs/pull/370758
https://github.com/NixOS/nixpkgs/pull/350549
https://github.com/NixOS/nixpkgs/pull/335850

`electron_33` will be EOL in about two weeks (2025-04-29).
https://www.electronjs.org/docs/latest/tutorial/electron-timelines ([permalink](https://github.com/electron/electron/blob/3041fd66cddac32cd1dc6a129e1edd46fe2c77ce/docs/tutorial/electron-timelines.md))

This PR removes the source build on Linux for electron 33 and marks the binary variants for Darwin and Linux as insecure.
electron_33 will still be available for an undetermined while. Linux will simply use the binary package instead of the source build, just like Darwin.

After this PR has been merged, users will be able opt-into the EOL version of electron as outlined by this eval error message:
```
❯ nix-instantiate -A electron_33
error:
       … in the condition of the assert statement
         at /home/teutat3s/CodeRoom/github.com/NixOS/nixpkgs/lib/customisation.nix:419:9:
          418|       drvPath =
          419|         assert condition;
             |         ^
          420|         drv.drvPath;

       … while evaluating the attribute 'handled'
         at /home/teutat3s/CodeRoom/github.com/NixOS/nixpkgs/pkgs/stdenv/generic/check-meta.nix:620:9:
          619|         # or, alternatively, just output a warning message.
          620|         handled = (
             |         ^
          621|           if valid == "yes" then

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: Package ‘electron-33.4.8’ in /home/teutat3s/CodeRoom/github.com/NixOS/nixpkgs/pkgs/development/tools/electron/binary/generic.nix:42 is marked as insecure, refusing to evaluate.


       Known issues:
        - Electron version 33.4.8 is EOL

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘electron-33.4.8’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "electron-33.4.8"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘electron-33.4.8’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "electron-33.4.8"
              ];
            }
```
The following packages are affected by this. Note that those package will continue to work, but users will be presented with the eval error above and have to opt-in.

If you are pinged as one of the maintainers of such package, you can do one of the following:

1. Check if upstream supports a newer electron version and open a PR in nixpkgs to use that instead OR
2. Try using a newer electron version than upstream suggests and if that turns out to be stable, open a PR in nixpkgs to use that instead OR
3. Do nothing in nixpkgs, and maybe make upstream aware that their electron version is EOL.

- [x] `rstudio` @ciil @cfhammill @tomasajt https://github.com/NixOS/nixpkgs/pull/397477
- [ ] `electron-fiddle` @andersk @tomasajt https://github.com/NixOS/nixpkgs/pull/402588
- [ ] `feishin` @onny @jlbribeiro
- [ ] `catalyst-browser` @jdev082
- [x] `ytmdesktop` @cjshearer https://github.com/NixOS/nixpkgs/pull/397639
- [x] `mattermost-desktop` @joko @liff https://github.com/NixOS/nixpkgs/pull/393773
- [x] `pocket-casts` @yayayayaka https://github.com/NixOS/nixpkgs/pull/396575
- [x] `heroic` @aidalgol https://github.com/NixOS/nixpkgs/pull/400790
- [x] `webcord-vencord` @NotAShelf @FlafyDev  https://github.com/NixOS/nixpkgs/pull/402054

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/397918
base-commit: 2091c38ec4a78a19230ef74053cd07988c908d4c
