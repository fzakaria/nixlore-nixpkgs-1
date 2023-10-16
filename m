From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `buildEnv`: not referencing all of its inputs
Date: Mon, 16 Oct 2023 17:23:22 +0000
Message-ID: <261454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261454
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Context

We're deploying with nix to remote - offline - systems who do not have access to a binary cache.
We build a set of standard configurations and then compute the set of derivations needed via `closureInfo`.

### Describe the bug

When `buildEnv` is used by [`system-path`](https://github.com/NixOS/nixpkgs/blob/4ef910059530798af9f36376f812488edf39d751/nixos/modules/config/system-path.nix#L168)
it will go through the list of `paths` provided and symlink all the paths.

It will only link the paths in `pathsToLink`. It also happens that will automatically pull in the `man` output of every derivation provided
(even if `documentation.enable = false`) because it is pulled from the [`meta.outputsToInstall`](https://github.com/NixOS/nixpkgs/blob/4ef910059530798af9f36376f812488edf39d751/pkgs/build-support/buildenv/default.nix#L66)
(note: `outputsToInstall` will [include the `man` output](https://github.com/NixOS/nixpkgs/blob/4ef910059530798af9f36376f812488edf39d751/pkgs/stdenv/generic/check-meta.nix#L426))

The drv will reference the `man` output of the input paths, but it won't appear in the output tree.

### Steps To Reproduce
```
with import <nixpkgs> {};

let
  #  https://github.com/NixOS/nixpkgs/blob/4ef910059530798af9f36376f812488edf39d751/nixos/modules/config/system-path.nix#L147
  pathsToLink =
    [ "/bin"
      "/etc/xdg"
      "/etc/gtk-2.0"
      "/etc/gtk-3.0"
      "/lib"
      "/sbin"
      "/share/emacs"
      "/share/hunspell"
      "/share/nano"
      "/share/org"
      "/share/themes"
      "/share/vim-plugins"
      "/share/vulkan"
      "/share/kservices5"
      "/share/kservicetypes5"
      "/share/kxmlgui5"
      "/share/systemd"
      "/share/thumbnailers"
    ];

  env = buildEnv {
    name = "env-with-tmux";
    paths = [ tmux ];
    inherit pathsToLink;
  };
in
  closureInfo {
    rootPaths = [ env ];
  }
```
The generated `closureInfo` will not include the `tmux.man` output although it's used for evaluation of the `buildEnv.drv`.

### Expected behavior

We expected `tmux.man` to be in the closure list.

This causes issues for us, as we ship the system-path (and all its dependencies) which are assumed
to be sufficient for rebuild `buildEnv` with slight variations.

### Notify maintainers

pinging a few people that touched buildEnv semi-recently: @Artturin @roberth @ggPeti @Ericson2314

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261454
