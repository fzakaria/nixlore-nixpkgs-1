From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ISSUE_TEMPLATE: avoid using maintainer usernames as headings
Date: Fri, 07 Mar 2025 08:50:01 +0000
Message-ID: <387825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387825
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#368656 moved the issue templates to YAML; this is awesome, but had the (unintentional?) side-effect of making the low-effort way to tag maintainers use markdown heading markup for the tags, rather than the previously-used horizontal rule below them.

If you tag a maintainer like this:

![image](https://github.com/user-attachments/assets/90f19412-6921-4119-b49b-bbc795b123e0)

The result looks like this:

![image](https://github.com/user-attachments/assets/cfe1dcfc-816e-4e5b-9a05-af21d03fa883)

I suspect what was intended was instead this:

![image](https://github.com/user-attachments/assets/ee26a7c0-1967-465f-a1c1-de7722148250)

![image](https://github.com/user-attachments/assets/d00ad19f-13d3-4d74-b81e-6ead3c33d02b)

---

This change is already visible in recent issues, e.g. #387705:

![image](https://github.com/user-attachments/assets/38484f36-a23a-472e-8d82-0b698e072ec0)

whereas older issues (searching for `"note for maintainers" created:<2025-01-13`, e.g. #362118) consistently use normal text followed by a horizontal rule:

![image](https://github.com/user-attachments/assets/81cca088-124b-4163-acae-0c2640069ac2)

@SigmaSquadron as the author of #368656, please do shout if this change was deliberate!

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
GitHub: https://github.com/NixOS/nixpkgs/pull/387825
base-commit: 7488ac7ab10a33fdda08050c79b473fbb7a4380a
