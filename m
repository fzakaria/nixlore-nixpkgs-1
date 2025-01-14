From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cyrus-imapd: sieveshell doesn't work
Date: Tue, 14 Jan 2025 11:02:12 +0000
Message-ID: <373697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373697
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Trying to run the `sieveshell` binary of the `cyrus-imapd`package returns an error instead of running the binary.

### Steps to reproduce

Run something like `nix-shell -p cyrus-imapd --run "sieveshell"`

### Expected behaviour

sieveshell runs without a compilation error

### Screenshots

_No response_

### Relevant log output

```console
Can't load '/nix/store/2cfq1dabwwndgw6wjsb46f0mi5n11i54-cyrus-imapd-3.10.0/lib/perl5/site_perl/5.40.0/x86_64-linux-thread-multi/auto/Cyrus/SIEVE/managesieve/managesieve.so' for module Cyrus::SIEVE::managesieve: /nix/store/2cfq1dabwwndgw6wjsb46f0mi5n11i54-cyrus-imapd-3.10.0/lib/perl5/site_perl/5.40.0/x86_64-linux-thread-multi/auto/Cyrus/SIEVE/managesieve/managesieve.so: undefined symbol: sqlite3_close at /nix/store/1i003ijlh9i0mzp6alqby5hg3090pjdx-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi/DynaLoader.pm line 206.
 at /nix/store/2cfq1dabwwndgw6wjsb46f0mi5n11i54-cyrus-imapd-3.10.0/bin/sieveshell line 71.
Compilation failed in require at /nix/store/2cfq1dabwwndgw6wjsb46f0mi5n11i54-cyrus-imapd-3.10.0/bin/sieveshell line 71.
BEGIN failed--compilation aborted at /nix/store/2cfq1dabwwndgw6wjsb46f0mi5n11i54-cyrus-imapd-3.10.0/bin/sieveshell line 71.
```


### Additional context

Possibly it would make sense to extend the corresponding nixos test to test the sieveshell command and the managesieve component of cyrus.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.9, NixOS, 25.05 (Warbler), 25.05.20250113.9abb87b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.92.0-dev-pre20250114-acbb3cf
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/anton/.config/nix/nix.conf:/nix/store/qykaps0qsl7xvz1i21q4rvkqx8jf5i82-stylix-kde-config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/anton/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/anton/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/anton/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/gv5fq1d1f94137nm0rd72kbd8b1fblw4-lix-2.92.0-dev-pre20250114-acbb3cf/share`
 - channels(root): `""`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`


### Notify maintainers

@Moraxyc @pingu
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [X] I assert that this is a bug and not a support request.
- [X] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [X] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/373697
