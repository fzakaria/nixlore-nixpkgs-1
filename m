From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrapFirefox: wrapped package contains postInstall, but it's not being executed
Date: Tue, 10 Dec 2024 23:02:29 +0000
Message-ID: <364056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364056
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

wrapped package contains `postInstall` attribute, but it is not being executed, due to lack of `runHook postInstall`. `postInstall` is defined here:

https://github.com/NixOS/nixpkgs/blob/cf793a6ae02dafbc1a8ee4bad8a6b0ea1d280cf9/pkgs/applications/networking/browsers/firefox/wrapper.nix#L420-L422

## Steps To Reproduce

Lack of `postInstall` execution can be shown the following way

1.Try to build the following derivation
```nix
{ pkgs ? import ./. {} }:

pkgs.firefox.overrideAttrs (old: {
  postInstall = old.postInstall or "" + ''
    exit 1
  '';
})
```
## Expected behavior

build of the derivation above would fail

## Metadata

using local clone of nixpkgs to build package, master, cf793a6ae02dafbc1a8ee4bad8a6b0ea1d280cf9

nix-info

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.10, NixOS, 24.11 (Vicuna), 24.11.git.4dc2fc4e62db`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/pamql22lhahpwxxn0dipxli69h1iqpay-nixpkgs-self`

## Notify maintainers

maintainers of Firefox: @lovesegfault @mweinelt

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364056
