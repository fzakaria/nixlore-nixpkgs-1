From: "D2ans0" <D2ans0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: proton-ge-bin: automatic version switching prevents multiple versions being available at the same time
Date: Sun, 02 Feb 2025 11:20:26 +0000
Message-ID: <378786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378786
X-GitHub-Login: D2ans0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

When installing multiple versions of proton-ge, I can only select one when within Steam, this seems to be caused by this PR: https://github.com/NixOS/nixpkgs/pull/355066

Example of my configuration:
```nix
{ pkgs, ... }:

{
  nixpkgs = {
    config = {
      packageOverrides = pkgs: {
        proton-ge9-5 = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/29fe096e2030dd8741bb97dc1c06547816ac957f.tar.gz") { config = { allowUnfree = true; }; };
        proton-ge9-13 = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/a09c9e044bde2d3dc076e914a6883b6ac3a02223.tar.gz") { config = { allowUnfree = true; }; };
        proton-ge9-18 = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/f975c8df9ec0c6ce5b50f8d43e7fdac085081914.tar.gz") { config = { allowUnfree = true; }; };
        proton-ge9-21 = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/37ce591b9853e4a88d7da23e729eb845267c23c9.tar.gz") { config = { allowUnfree = true; }; };
        proton-ge9-23 = import (fetchTarball "https://github.com/NixOS/nixpkgs/archive/984735ce44e9af59ff2a1ec713cb52ee9e4ec845.tar.gz") { config = { allowUnfree = true; }; };
      };
    };
  };

  programs.steam = {
    enable = true;
    remotePlay.openFirewall = true;
    dedicatedServer.openFirewall = true;
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs; [ 
      proton-ge9-5.proton-ge-bin
      proton-ge9-13.proton-ge-bin
      proton-ge9-18.proton-ge-bin
      proton-ge9-21.proton-ge-bin
      proton-ge9-23.proton-ge-bin
    ];
    protontricks.enable = true;
  };

  programs.gamemode.enable = true;
}

```

### Steps to reproduce

Install multiple versions of proton-ge that were released after the change
Open steam, and check compatibility tools for a game, only "proton-ge" is selectable

### Expected behaviour

multiple versions should be available in the dropdown list

### Screenshots

![Image](https://github.com/user-attachments/assets/1e84db9a-e04d-4bd3-b8a8-a0dd9148fc00)

As you can see above, versions 9-5, 9-13, and 9-18 are listed separately, while 9-21 and 9-23 are both listed as "proton-ge"

### Relevant log output

```console

```

### Additional context

I believe that the functionality the change provides is nice, and can be useful in most contexts. However some titles may only work with a certain version of proton, which is why having multiple installed can prove useful. Maybe have a separate proton-ge package that doesn't override the previous one?

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.72, NixOS, 24.11 (Vicuna), 24.11.713719.4e96537f163f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


### Notify maintainers

@NotAShelf 
@Shawn8901 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/378786
