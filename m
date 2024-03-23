From: "ithinuel" <ithinuel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`TCLLIBPATH`_does_not_get_passed_to_git=E2=80=99s_gui_tools?= =?utf-8?q?_(gitk_&_git-gui).?=
Date: Sat, 23 Mar 2024 10:41:46 +0000
Message-ID: <296232.c2016445216@nixpkgs.nixlore.dev>
In-Reply-To: <296232@nixpkgs.nixlore.dev>
References: <296232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296232#issuecomment-2016445216
X-GitHub-Login: ithinuel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the package above added to my packages,

1. `git gui` does not pick up the theme and stays in its default blinding white background & grey frames.
2. if I export this variable in my environment `git gui` picks the theme as expected.
3. Nothing. The variable is not in my environment
4. From a `nix-shell -p tk`, I get `clam alt default classic`.
   If I set `TCLLIBPATH` to `awthemes`’s outPath, that command shows: `clam alt default awdark classic`

I am very new to nix so I might get things terribly wrong.
My understanding is that [`mkTclDerivation`](https://github.com/NixOS/nixpkgs/blob/b0c2a800d67abf7c27d55b80d4f6c54e19a0b5d4/pkgs/development/interpreters/tcl/generic.nix) sets up the [hook](https://github.com/NixOS/nixpkgs/blob/b0c2a800d67abf7c27d55b80d4f6c54e19a0b5d4/pkgs/development/interpreters/tcl/tcl-package-hook.sh) handling the `TCLLIBPATH` update.

On packages featuring binaries, the hook [wrap](https://github.com/NixOS/nixpkgs/blob/b0c2a800d67abf7c27d55b80d4f6c54e19a0b5d4/pkgs/development/interpreters/tcl/tcl-package-hook.sh#L43-L64) the program as required.

As far as I understand, the `git` package [does not rely](https://github.com/NixOS/nixpkgs/blob/b0c2a800d67abf7c27d55b80d4f6c54e19a0b5d4/pkgs/applications/version-management/git/default.nix#L258-L271) on this hook to wrap the programs.

Out of curiosity I vim’ed `wish` and noticed the argument passed to `makeCWrapper` only have the `tk` library.
This makes me wonder whether the reason gitk does not see the theme is because I’m adding gitFull in my `/etc/nix/configuration.nix` while the theme is only added later on (via home manager).

Then I tried:
```nix
let
  pkgs = import <nixpkgs> { config = {}; overlays = []; };
in
pkgs.mkShellNoCC {
    packages = with pkgs; [
        (pkgs.callPackage ./awtheme.nix {})
    ];
}
```
And in this shell, `TCLLIBPATH` was set appropriately, so I’m starting to wonder if that’s not an issue with home-manager possibly not keeping that extra environment variable?
