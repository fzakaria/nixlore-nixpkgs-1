From: "briancarbone" <briancarbone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Vim 9 configuration desperately needs to be reworked
Date: Wed, 02 Jul 2025 21:22:01 +0000
Message-ID: <421913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/421913
X-GitHub-Login: briancarbone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a handful of relatively egregious issues:

1. Because vimrc is passed to Vim within the wrapper script using `-u`, none of the [criteria](https://vimhelp.org/starting.txt.html#compatible-default) for automatic setting of `nocompatible` are met. In vim9 script, the first line of vimrc MUST be "vim9script," but that won't work if "compatible" is set. Thus, you must wrap the Vim wrapper and apply `-N` or do something like:

```nix
  fixVim =
    package:
    package.overrideAttrs (drv: {
      postBuild = ''
        sed -i 's/exec "\/[^"]*"/& -N/' $out/bin/vim
      '';
    });
```

2. Installing a package like [vim-devel](https://github.com/lifepillar/vim-devel) is terribly inconvenient:

```nix
  mkPlugin =
    name: src:
    pkgs.vimUtils.buildVimPlugin {
      inherit name src;
    };

  mkNamespace =
    src: dirs:
    let
      scan = dir: {
        ${dir} = lib.mapAttrsToList (name: _: mkPlugin name "${src}/${dir}/${name}") (
          builtins.readDir "${src}/${dir}"
        );
      };
    in
    lib.foldl' (acc: dir: acc // scan dir) { } dirs;

  programs.vim = {
    enable = true;
    defaultEditor = true;
    package = fix (
      pkgs.vim-internal.customize {
        vimrcConfig = {
          packages = {
            devel = mkNamespace inputs.vim-devel-git [
              "start"
            ];
...
```

3. Nixpkgs inserts the runtime path into the vimrc file. If the vimrc file is vim9 script, then you need...

```nix
          beforePlugins = ''
            vim9script
          '';
```

... such that `vim9script` appears as the first line in the file, but if you want proper vim9 script syntax highlighting, then you must also insert that at the top of the `.vimrc` file and do something like this to strip the first line (I also do variable replacement):

```nix
          customRC =
            let
              content =
                builtins.readFile
                  (pkgs.replaceVars ./vimrc {
                    coc_node_path = "${pkgs.nodejs}/bin/node";
                  }).outPath;
              lines = lib.splitString "\n" content;
              tail = builtins.tail lines;
              stripped = builtins.concatStringsSep "\n" tail;
            in
            stripped;

```

Perhaps it would be best if `customize` provided the runtime path as a lambda argument that can be slotted into a complete vimrc with replaceVars (or by just inlining the whole thing). `-N` (or wrapper flags more generally) should be configurable as well. The whole ordeal is begging for an overhaul, though.

@das_j
@equirosa
@philiptaron

---
GitHub: https://github.com/NixOS/nixpkgs/issues/421913
