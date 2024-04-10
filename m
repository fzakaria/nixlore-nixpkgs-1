From: "hufman" <hufman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: audacious plugins are hard to extend, causing infinite recursion
Date: Wed, 10 Apr 2024 15:30:37 +0000
Message-ID: <303143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303143
X-GitHub-Login: hufman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The audacious package imports audacious-plugins to build most of the common plugins and then link them into the audacious lib path.
However, this makes it hard to add more audacious plugins, like vgmstream. The vgmstream package currently has its [audacious output disabled](https://github.com/NixOS/nixpkgs/blob/6347cd23dcc2b020dd4ea5bfe5871be35e95ae63/pkgs/applications/audio/vgmstream/default.nix#L28), because importing the audacious package causes an infinite recursion error.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add vgmstream to audacious-plugins buildInputs
2. Add audacious to vgmstream's buildInputs and comment out the disable configure flag
3. nix-shell -p audacious-plugins

### Expected behavior
I expected that adding vgmstream to audacious-plugins would enable the plugin.

### Screenshots
Instead, the build crashes with an infinite recursion.

### Additional context
How is it currently working for audacious to import audacious-plugins and audacious-plugins to import audacious? Can this same magic be extended to other plugins?
This [guide](https://stackoverflow.com/questions/38282478/how-to-package-plugins-for-an-application-for-nixos) about how fcitx is packaged shows that fcitx-addons imports fcitx with no reverse import, should the audacious package be refactored to be similar? 
Should the audacious package gain an extra parameter to take extra plugin derivations, which can be created outside of the audacious-plugins derivation?

### Notify maintainers

@eelco @RamKromberg @ttuegel @thiagokokada 

### Metadata

```console
hufman@nixos:/build_tmp/nixpkgs/pkgs/applications/audio/audacious$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 5.10.66, NixOS, 23.11 (Tapir), 23.11.20231129.50aa30a`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(hufman): `"home-manager-23.05.tar.gz"`
 - channels(root): `"nixos-23.11, nixos-23.11-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/303143
