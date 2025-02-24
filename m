From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: electron-bin: using makeWrapper breaks fuse logic
Date: Mon, 24 Feb 2025 20:20:03 +0000
Message-ID: <384854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384854
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Edit: I opened https://github.com/NixOS/nixpkgs/pull/384865

This is a minor issue, but would be nice to have it be fixed.

The problem is that `electron-bin` doesn't use a wrapper derivation: it just wraps `$out/libexec/electron/*` with `wrapGAppsHook`.
`electron-fuses` works by detecting a specific sequence of bytes in the `electron` binary and changing some values relative to that. However, this can't happen if we use `makeWrapper`, since it is not the original binary. As it can't detect the relevant bytes, it leads to an error.

What I wish would be done is have `$out/libexec/electron` be `makeWrapper`-less and either do our wrapping in another derivation, like with the source builds, or just do the wrapping in `$out/bin`.

Currently, all 3 executables are being wrapped (since `$out/libexec` is auto-wrapped by wrapGAppsHook). I don't know if there's any benefit of `chrome_crashpad_handler` and `chrome-sandbox` being wrapped
Maybe just wrapping `electron` through `$out/bin/electron` would be sufficient.

---


An important thing to note is that currently, `electron-fuses` "works" with the source builds, but is not being utilized currently at all.
This is because on linux we always discard the generated copy of electron and use our own copy instead. This means that even if the fuse-flipping functionality works, the generated binary would be removed anyways.

This issue is not urgent, since we can just disable the fuse-flipping logic on linux.

Note: we currently don't deduplicate darwin electron instances, so electron-fuses is actually doing something there. Luckily, no `makeWrapper` logic is used inside the `$out/Application` dir of electron, so it works fine.


### Steps to reproduce

Try building an app that uses electron-fuses but replace `electron` with `electron-bin`.

I encountered this issue when working with `bitwarden-desktop`. (It's currently patched out)

### Expected behaviour

The fuse-flipping logic works.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.13, NixOS, 25.05 (Warbler), 25.05.20250213.1128e89`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/56m82shl5xdjl0s54licn6davvpj12as-source`

### Notify maintainers

@yayayayaka @teutat3s 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/384854
