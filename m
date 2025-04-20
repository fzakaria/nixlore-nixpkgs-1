From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Rename and improve luanti/minetest module
Date: Sun, 20 Apr 2025 19:03:13 +0000
Message-ID: <400372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400372
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this draft PR following the discussion [here](https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2817121119).

It introduces the following general improvements to the luanti-server module in nixpkgs:

- add `openFirewall` option
- allow multiple instances of minetest servers
- choose the `package` to use for each instance
- rename to luanti
- Use these systemd options instead of creating a minetest user:
   ```nix
   serviceConfig = {
      DynamicUser = true;
      StateDirectory = "minetest-${name}";
    };
  ```This also removes the flag `ENABLE_PROMETHEUS` from the build of minetest/luanti, as it's the default option in the luanti build instructions and it makes it harder to run multiple instances concurrently(see the [discussion](https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2817121119) mencioned above)

Also added the option `fetchGame` witch might be contentious. By default it fetches the [minetest_game](https://github.com/luanti-org/minetest_game) witch is the base game, but users can use `fetchFromGitHub` or `fetchgit`to get other games like mineclonia or voxeLibre like is explained in the examples in the options.

I tested the module in my own config and it was working, but while making the PR I also changed the name to luanti and added assertions for new users to get instructions on how to migrate to the new configuration, but I never did that before so it might not be done ideally and I didn't test since then, thus I'm keeping this in draft until I get around to testing it or if someone wants to give test it for me as I'm not on unstable branch rn, I'll probably have to make a couple changes to my config before I can test it.

CC @lomenzel @06kellyjac

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/400372
base-commit: dfef6b0bb2df864b02b01634cbf2c69a471040d8
