From: "Nivalux" <Nivalux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vivaldi: does not work in 25.05 in plasma6 with a disabled KDE Wallet
Date: Tue, 20 May 2025 17:38:31 +0000
Message-ID: <409134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409134
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I updated my system today to nixos 25.05 and had the issue, that vivaldi would not start anymore.
Part of it got resolved, following these:

https://discourse.nixos.org/t/new-install-vivaldi-not-starting/53282/7
https://github.com/NixOS/nixpkgs/pull/292148

But then it would load the windows, but the content would not load.
When starting it in a console, I got a lot of error messages, that it could not find or communicate with kwallet6, which I had disabled in my kde plasma settings.

Enabling the KDE wallet again solves this, but spams the open wallet dialog when opening the browser.
The browser also only renders properly, when all kde wallet dialogs are closed again.

This might be related to and being a chromium issue:
https://github.com/NixOS/nixpkgs/issues/319353


### Steps to reproduce

install vivaldi with:

```nix
    pkgs.vivaldi.overrideAttrs (oldAttrs: {
      dontWrapQtApps = false;
      dontPatchELF = true;
      nativeBuildInputs = oldAttrs.nativeBuildInputs ++ [ pkgs.kdePackages.wrapQtAppsHook ];
    })

```
Open vivaldi via terminal or desktop icon.
It will show many errors, when KDE Wallet is disabled, but it won't crash. Does not render the content in the windows.

### Expected behaviour

Working properly without KDE wallet enabled

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.7, NixOS, 25.05 (Warbler), 25.05.20250518.ca49c43`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/3kzy3l0crd43wyyf3b34iwpssdly06ww-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/409134
