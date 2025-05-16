From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/pam: Google Authenticator 2FA support over XRDP
Date: Fri, 16 May 2025 21:30:26 +0000
Message-ID: <407736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407736
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

XRDP currently does not decouple the first and second authentication factor request so both the password and the OTP should be passed in the single password field.

The current PAM configuration for Google Authenticator does not allow this by causing invalid verification on PAM side.

The proposed fix adds the `forward_pass` parameter on a service (i.e., `xrdp_sesman`) PAM module when `google-authenticator` is enabled.

In this manner, the Google Authenticator module can actually work by providing `[password][6digitsOTP]`.

Added `nullok` setting in order to allow the addition or removal of specific users from 2FA: in a system with more than one user, if user A would like to keep the 2FA, and the user B no, the user B can remove `.google-authenticator` file and the 2FA won't be enforced just for him/her.

It can be manually verified by adding the following in `configuration.nix`:
```nix
  security.pam.services.xrdp-sesman.text = ''
    # Account management.
    account required ${pkgs.pam}/lib/security/pam_unix.so

    # Authentication management.
    auth optional ${pkgs.pam}/lib/security/pam_unix.so likeauth nullok 
    auth required ${pkgs.google-authenticator}/lib/security/pam_google_authenticator.so no_increment_hotp forward_pass nullok
    auth sufficient ${pkgs.pam}/lib/security/pam_unix.so likeauth nullok try_first_pass
    auth required ${pkgs.pam}/lib/security/pam_deny.so

    # Password management.
    password sufficient ${pkgs.pam}/lib/security/pam_unix.so nullok yescrypt

    # Session management.
    session required ${pkgs.pam}/lib/security/pam_env.so conffile=/etc/pam/environment readenv=0
    session required ${pkgs.pam}/lib/security/pam_unix.so
    session required ${pkgs.pam}/lib/security/pam_loginuid.so
    session optional ${pkgs.systemd}/lib/security/pam_systemd.so
    session required ${pkgs.pam}/lib/security/pam_limits.so conf=${pkgs.pam}/etc/security/limits.conf
  '';
```
- Built on platform(s)
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [X] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/407736
base-commit: 34d080eed0d7f69579cb66e5cf68002e7035ac95
