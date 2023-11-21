From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: trouble using zsh plugins
Date: Tue, 21 Nov 2023 15:31:16 +0000
Message-ID: <268985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268985
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hi there,
i found nixpkgs has a package `zsh-history-search-multi-word`, but i cannot figure out how to use it.

### Describe the bug
i cannot get this plugin to both build and load

### Steps To Reproduce

i tried:

```zsh
{ pkgs, lib, ... }:

{
  programs.zsh = {
    enable = true;
    plugins = with pkgs; [
      zsh-history-search-multi-word
    ];
  };
}
```

which upon build yields:
```
error: The option `programs.zsh.plugins."[definition 1-entry 1]".__ignoreNulls' does not exist.
```

```zsh
{ pkgs, lib, ... }:

{
  home.packages = with pkgs; [
    zsh-history-search-multi-word
  ];

  programs.zsh = {
    enable = true;
    oh-my-zsh = {
      enable = true;
      plugins = [
        "history-search-multi-word"
      ];
    };
  };
}
```

which upon opening a `zsh` shell yields:
```
[oh-my-zsh] plugin 'history-search-multi-word' not found
```

(similar if you prepend with `zsh-`.)

### Expected behavior
plugin builds and loads

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@sei40kr @pSub @Artturin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

i only use flakes, in this case:

```console
    "master": {
      "locked": {
        "lastModified": 1699436246,
        "narHash": "sha256-RvYt1hRWAbBIT/QApyztv/u0eoJuq59fSGtohZhktT0=",
        "owner": "nixos",
        "repo": "nixpkgs",
        "rev": "7a1f927eea31dcc5f224557641a70724d3908c06",
        "type": "github"
      },
      "original": {
        "owner": "nixos",
        "ref": "master",
        "repo": "nixpkgs",
        "type": "github"
      }
    },
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268985
