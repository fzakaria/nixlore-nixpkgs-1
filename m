From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `security.acme` requires too strict assertions.
Date: Sat, 04 Jan 2025 11:13:50 +0000
Message-ID: <370825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370825
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Currently, the definition contains an assertion that checks that an email has been provided.

https://github.com/NixOS/nixpkgs/blob/6df24922a1400241dae323af55f30e4318a6ca65/nixos/modules/security/acme/default.nix#L899-L906

According to official documentation, this value can also be provided via `LEGO_ACCOUNT_EMAIL`:

https://github.com/go-acme/lego/blob/b83c1d5f648a4e01adf247908ab2b5818b938dfb/docs/content/usage/cli/Obtain-a-Certificate.md?plain=1#L111-L122

## Steps To Reproduce

Steps to reproduce the behavior:

1. Do neither set `defaults.email` or `certs.<name>.email`.

## Expected behavior

The derivation does not pass the `--email <value>` pair to the `lego` CLI inside its systemd activation unit.

## Screenshots

## Additional context

## Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.61, NixOS, 24.05 (Uakari), 24.05.20241116.e8c38b7`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.8`
 - nixpkgs: `/nix/store/ly4s3hw35dd1c2vsd694y2715pc1d2c1-source`
```
## Notify maintainers

@aanderse
@arianvp
@emily
@flokli
@m1cr0man

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370825
