From: "donn" <donn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.pyglet: add darwin support
Date: Sat, 21 Jun 2025 15:12:58 +0000
Message-ID: <418779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418779
X-GitHub-Login: donn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This adds a separate `postPatch` for Darwin-based platforms.

Like Linux, running the tests headlessly is bordering on impossible. I ran the recommended test suite using `nix develop` and it all seems to be working fine.
```console
$ pytest --ignore-glob=tests/base --ignore-glob=tests/interactive --ignore-glob=tests/integration --ignore-glob=tests/unit/text/test_layout.py
========================== test session starts ===========================
platform darwin -- Python 3.12.10, pytest-8.4.1, pluggy-1.6.0
rootdir: /Users/donn/Code/pyglet
configfile: pytest.ini
collected 648 items                                                      

tests/unit/math/test_mat.py .....
tests/unit/math/test_quat.py .....
tests/unit/math/test_vec2.py ......................................
tests/unit/math/test_vec3.py .................................
tests/unit/math/test_vec4.py ................................
tests/unit/media/test_listener.py .ss
tests/unit/media/test_player.py ........................
tests/unit/media/test_sources.py .........s...........sss
tests/unit/media/test_synthesis.py ....................................
tests/unit/platform/test_mac_objc.py .....
tests/unit/shader/test_shader.py ....
tests/unit/shapes/test_bordered_rectangle.py ..............
tests/unit/shapes/test_shapes.py ..........................................................................................xx......................................................................................................................................................
tests/unit/test_atlas.py .......
tests/unit/test_clock.py ..sssss...s..s..s..............
tests/unit/test_clock_freq.py ....
tests/unit/test_events.py .....................
tests/unit/test_font.py ..
tests/unit/test_input.py .
tests/unit/test_resource_path.py ............
tests/unit/test_sprite.py ...................................................
tests/unit/test_text.py ..........................................
tests/unit/text/test_caret.py ............

=============== 632 passed, 14 skipped, 2 xfailed in 3.71s ===============
```
- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [x] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/418779
base-commit: cc80af1b81627d5a61f075d5de486dd143a8540e
