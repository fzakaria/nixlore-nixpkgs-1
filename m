From: "classic-ally" <classic-ally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apple-sdk: add multiple URLs for fetching SDK
Date: Thu, 27 Feb 2025 22:02:58 +0000
Message-ID: <385650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385650
X-GitHub-Login: classic-ally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Internet Archive mirrors are unreliable for pulling SDKs, with 400 error pulling the .pkg currently when attempting to build macOS-SDK-11.3 (and some other versions, but this is the one I noted as it is how I encountered the issue):
```
curl: (22) The requested URL returned error: 400
error: cannot download macOS-SDK-11.3 from any mirror
error: builder for '/nix/store/1y35ds4bsp1mc87l7jms0lpd617wqy78-macOS-SDK-11.3.drv' failed with exit code 1;
       last 19 log lines:
       >
       > trying https://web.archive.org/web/20250210235110/https://swcdn.apple.com/content/downloads/02/62/071-54303-A_EU2CL1YVT7/943i95dpeyi2ghlnj2mgyq3t202t5gf18b/CLTools_macOSNMOS_SDK.pkg
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:--  0:00:02 --:--:--     0
       > curl: (22) The requested URL returned error: 400
(...)
error: 1 dependencies of derivation '/nix/store/fjhm3zwm1f0rrkkjshzmw09ygrymmb77-apple-sdk-11.3.drv' failed to build
```
I notice this change to using the archive links is [only about 2 weeks old](https://github.com/NixOS/nixpkgs/commit/8f6d2b14efe41b6bbed6be180d4487ace1c84bb5) due to Apple deprecating versions occasionally; to ensure we keep this insurance against Apple mirrors going down, both the Internet Archive URL and the Apple URL is included, and `fetchurl`'s inbuilt ability to take a list of URLs is leveraged.

For testing, I don't see any test suite, but I did a local nix-build and can confirm for 11.3 it successfully uses direct Apple mirror after internet archive mirror fails, and in other cases it uses Internet Archive mirror.

No SHA checksums are changed.

## Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/385650
base-commit: bd92f7fb61a8af77d32a35320017d083ee2a82eb
