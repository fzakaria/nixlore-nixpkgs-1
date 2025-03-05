From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: polkit-kde-agent: update suggests incorrect package
Date: Wed, 05 Mar 2025 09:39:52 +0000
Message-ID: <387246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387246
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

I tried updating my System to latest unstable and was asked to switch to using `kdePackages.polkit-kde-agent` which does not exist

Error when trying to update:
```nix
       error: The top-level polkit-kde-agent alias has been removed.

       Please explicitly use kdePackages.polkit-kde-agent for the latest Qt 6-based version,
       or libsForQt5.polkit-kde-agent for the deprecated Qt 5 version.

       Note that Qt 5 versions of most KDE software will be removed in NixOS 25.11.
``` 

Error after replacing the package as suggested:
```nix
       error: attribute 'polkit-kde-agent' missing
       at /nix/store/i5gwa6xsk070inc8gjwn3va3qz7p8snp-source/homeManager/modules/hyprland.nix:18:7:
           17|       xdg-desktop-portal-hyprland
           18|       kdePackages.polkit-kde-agent
             |       ^
           19|     ];
       Did you mean polkit-kde-agent-1?
``` 

This is where the package name is infered:
https://github.com/NixOS/nixpkgs/blob/e7de44d62a13ba9e45ea5586912d1af16533ec59/pkgs/top-level/aliases.nix#L84

### Steps to reproduce

1. add `polkit-kde-agent` to system.packages
2. nixos-rebuild switch
3. Get greeted by the suggestion to switch to the other package

### Expected behaviour

nixos suggests an existing package

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.69, NixOS, 25.05 (Warbler), 25.05.20250108.bffc22e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/v0g0bxsd5gw6k0jz2855f8h7l1218925-source`

### Notify maintainers

@ilya-fedin 
@LunNova 
@mjm 
@NickCao 
@SuperSandro2000 
@ttuegel 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/387246
