From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild-ng: --sudo --ask-sudo-password fails with sudo-rs
Date: Sun, 05 Jan 2025 15:30:27 +0000
Message-ID: <371156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371156
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When using `nixos-rebuild-ng` with `--target-host --sudo --ask-sudo-password` the script passes the argument `'--prompt=` to `sudo`. This works with the original `c` implementation of `sudo` but if the target host is using [sudo-rs](https://search.nixos.org/options?channel=unstable&show=security.sudo-rs.enable&from=0&size=50&sort=relevance&type=packages&query=sudo-rs) then this fails with the following error:
```
'prompt' does not take any arguments
```I am unsure if this error is also present in the original `nixos-rebuild` implementation, but can test if anyone is interested.

## Steps To Reproduce

Steps to reproduce the behavior:

1. On target-host disable `c` `sudo` and enable `sudo-rs` with the following snippet
```
  security = {
    sudo.enable = false;
    sudo-rs .enable = true;
  };
```
2. Run `nixos-rebuild --flake . --target-host <host> --sudo --ask-sudo-password switch`
3. Observe error.

## Expected behavior

Ideally `nixos-rebuild-ng` would work without error when using `security.sudo-rs.enable = true;`.

I appreciate though that it may be decided that this is an upstream issue for `sudo-rs`, and that is quite fair.

A similar judgement was made with regard to `doas` in https://github.com/NixOS/nixpkgs/issues/366527

## Screenshots

I do not think they would convey any extra information.

## Additional context

It would seem that the issue is that `sudo-rs` does not yet support the the `--prompt` argument, or does so in a way divergent from the original `sudo`.

The `sudo-rs` usage message does not mention a prompt arg anyway.
```
usage: sudo -h | -K | -k | -V
usage: sudo -v [-knS] [-g group] [-u user]
usage: sudo -l [-knS] [-g group] [-U user] [-u user] [command [arg ...]]
usage: sudo [-knS] [-D directory] [-g group] [-u user] [-i | -s] [command [arg ...]]
usage: sudo -e [-knS] [-D directory] [-g group] [-u user] file ...
```
## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.8, NixOS, 25.05 (Warbler), 25.05.20250102.6df2492`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/apfqvr9kddcl6fscjvb92p4xdrqzcwk0-source`
```
## Notify maintainers

@thiagokokada

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371156
