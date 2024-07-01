From: "chaorace" <chaorace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gruvbox-gtk-theme does not provide Gruvbox GTK theme anymore
Date: Mon, 01 Jul 2024 15:29:05 +0000
Message-ID: <323833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323833
X-GitHub-Login: chaorace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Following #319517, the `gruvbox-gtk-theme` no longer provides a working GTK theme. This is because the theme's Github repository switched to providing source files on the source tree rather than the previously offered precompiled theme files.

The package is also outdated again, which would be nice to have fixed when this issue gets worked on.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Ensure current nixpkgs channel is unstable
2. Add `gruvbox-gtk-theme` to system packages and switch
3. Go to the GTK theme path in the current nixprofile: `/share/themes/`
4. Note the incorrect addition of build files such as: `build.sh`, `install.sh`, `gtkrc.sh`, `src/`
5. Note the lack of any directories with a name containing "Gruvbox", the lack thereof meaning that the theme is not being provided for GTK to find

### Expected behavior
When installed, the package should add themes to the nixprofile `/share/themes/` path in the form of "Gruvbox-*" directories.

### Additional context
The previous version of the package provided 16 premade theme variants, but the new `install.sh` does not produce the same results. Instead, `install.sh` is capable of creating a much larger number of permutations which would probably be a bad idea to attempt completely including for this package.

One option would be to simply provide the same 16 variations that are offered prebuilt on [the pling page](https://www.pling.com/p/1681313/) -- this is essentially how the package used to work back when the repository provided the exact same prebuilt theme files. I think it would be better, however, if the package were changed to simply provide the default light/dark builds with new package override options for configuring the `install.sh` build flags.

### Notify maintainers
@luftmensch-luftmensch @Math-42

### Metadata
```console
[chao@chao-desktop ~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/k4996pr5b2nfmxyvzbm8r5wysz9b10ii-nix-info
copying path '/nix/store/k4996pr5b2nfmxyvzbm8r5wysz9b10ii-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.11-3-MANJARO, Manjaro Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.1`
 - nixpkgs: `/home/chao/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/323833
