From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/steam: fix evaluation failure when `fonts.packages` contains path
Date: Tue, 28 May 2024 05:30:59 +0000
Message-ID: <315149.c2134374297@nixpkgs.nixlore.dev>
In-Reply-To: <315149@nixpkgs.nixlore.dev>
References: <315149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315149#issuecomment-2134374297
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A more correct method might be:
>
> 1. Change the type of `programs.steam.fontPackages` to `listOf path`, aligning to `fonts.packages`.
> 2. `let` a new package `steamFonts`, which aggregates all paths in `fontPackages` and installs to `$out/share/fonts` (like `x11Fonts` in https://github.com/nixos/nixpkgs/blob/master/nixos/modules/config/fonts/fontdir.nix#L9-L21).
> 3. `programs.steam.extraPackages = [ steamFonts ];`
> 4. (optional) Rename `fonts.packages` to some other name like `fonts.directories`, and rename `programs.steam.fontPackages` to `programs.steam.fontDirectories` in a separate PR.
> 5. (further) find a way to let Steam respect system Fontconfig configurations.

I tested 1-3 on my machine with `nixos-unstable` and it works fine.
<https://github.com/linyinfeng/dotfiles/blob/main/nixos/modules/programs/steam/fonts.nix>

It is pretty simple.
```nix
let
  ...
  steamFontsDir = pkgs.symlinkJoin {
    name = "steam-fonts-dir";
    paths = cfg.fontPackages;
  };
  steamFonts = pkgs.runCommand "steam-fonts" { preferLocalBuild = true; } ''
    mkdir -p "$out/share"
    ln -s "${steamFontsDir}" "$out/share/fonts"
  '';
in
{
  options.programs.steam = {
    ...
    fontPackages = lib.mkOption {
      type = lib.types.listOf lib.types.path;
      ...
    };
    ...
  };
  ...
  config = {
    ...
    programs.steam.extraPackages = [ steamFonts ];
    ...
  };
}
```
The only problem is that the resulting "/usr/share/fonts" is somehow messy, but Fontconfig does not care and the fonts work in-game.
```
$ steam-run eza /usr/share/fonts --tree --level 3
/usr/share/fonts
├── lib
│  └── X11
│     └── fonts
└── share
   ├── doc
   │  └── liberation-fonts-2.1.5
   ├── fonts
   │  ├── cantarell
   │  ├── fonts.dir
   │  ├── fonts.scale
   │  ├── noto
   │  ├── opentype
   │  ├── truetype
   │  ├── unifont.otb
   │  ├── unifont.pcf.gz
   │  ├── variable
   │  ├── wqy-microhei.ttc
   │  └── wqy-zenhei.ttc
   └── metainfo
      └── org.gnome.cantarell.metainfo.xml
```
![image](https://github.com/NixOS/nixpkgs/assets/11229748/2c17cebf-4ce6-456e-9076-475a9f4e488f)

(RimWorld in Simplified Chinese)
