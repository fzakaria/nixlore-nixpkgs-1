From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Tue, 28 May 2024 06:14:21 +0000
Message-ID: <315127.c2134421047@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2134421047
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to be sure, check if this say x11
```console
~ via 🐍 v3.10.12 
nu ❯ $env.XDG_SESSION_TYPE
x11
```
Yup.
> Also seems like Pop!_OS does logs differently [...]

No dice. Made a log dump from Settings > Support, rummaged through it in File Roller, didn't find anything.

> Just to rule out that glxinfo says you don't have a graphics stuff because you installed it with Nix[...]
```
~ via 🐍 v3.10.12 
nu ❯ sudo apt install mesa-utils
[...]

~ via 🐍 v3.10.12 took 7s 
nu ❯ which glxinfo
╭───┬─────────┬──────────────────┬──────────╮
│ # │ command │       path       │   type   │
├───┼─────────┼──────────────────┼──────────┤
│ 0 │ glxinfo │ /usr/bin/glxinfo │ external │
╰───┴─────────┴──────────────────┴──────────╯

~ via 🐍 v3.10.12 
nu ❯ glxinfo
name of display: :1
display: :1  screen: 0
direct rendering: Yes
server glx vendor string: SGI
server glx version string: 1.4
[...]

~ via 🐍 v3.10.12 
nu ❯ 
```
Hmm...
> Also, what happens when you change the last line in your script to run osu! that is installed with Nix?

This.

https://github.com/NixOS/nixpkgs/assets/74984624/8fcd0ba4-64e9-4f72-9da5-649f69109e49

Oh, and...
```console
~ via 🐍 v3.10.12 
nu ❯ which 'osu!'
╭───┬─────────┬────────────────────────────────┬──────────╮
│ # │ command │              path              │   type   │
├───┼─────────┼────────────────────────────────┼──────────┤
│ 0 │ osu!    │ /home/ps/.nix-profile/bin/osu! │ external │
╰───┴─────────┴────────────────────────────────┴──────────╯
```

> It's still surprising that the AppImage version starts.

I find it even more surprising that this fully worked on NixOS (I could post some good scores and whatnot--and I didn't get banned!) but not on Pop!_OS.

> A quick fix may be running glxinfo (and osu!) installed with Nix using this environment variable: `LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib";`.

Nope.
```console
~ via 🐍 v3.10.12 
nu ❯ LD_LIBRARY_PATH="/run/opengl-driver/lib:/run/opengl-driver-32/lib" nix run nixpkgs#glxinfo
name of display: :1
Error: couldn't find RGB GLX visual or fbconfig
```

> For Non-NixOS however, try these: https://nixos.wiki/wiki/Nixpkgs_with_OpenGL_on_non-NixOS.

Primarily for my OCD--and the whole reason why I'm using home-manager to deal with userland package management--I want everything to be declarative and seamless, so using a shell script is a non-starter to that end. As for nixGL...I've been trying fruitlessly, off-and-on for hours, to figure out how to inject an OpenGL library package into the osu-lazer-bin package. I tried "wrapping" the package, like [this](https://github.com/nix-community/nixGL/issues/44#issuecomment-2080393839), but I keep getting the same logs:
```console
~/.config/home-manager
nu ❯ home-manager switch --impure
[...]

~/.config/home-manager took 7s 
nu ❯ osu!

~/.config/home-manager took 3s 
nu ❯ ls ~/.local/share/osu/logs | get name | filter {|it| $it | str ends-with 'runtime.log'} | sort --natural --reverse | first | open $in
[...cue the exact same logs...]

~/.config/home-manager 
nu ❯ 
```
```nix
# utils.nix
{
  pkgs,
  lib,
  ...
}: {
  # https://github.com/nix-community/nixGL/issues/44#issuecomment-2080393839
  nixGLWrap = let
    wrap = pkg: program: args:
      pkgs.writeShellScriptBin program ''
        exec ${pkgs.nixgl.nixGLIntel}/bin/nixGLIntel ${pkg}/bin/${program} ${args} "$@"
      '';
  in
    pkg: programArgs:
      pkgs.symlinkJoin {
        name = "${pkg.name}-nixgl-wrapper";
        paths = (lib.mapAttrsToList (wrap pkg) programArgs) ++ [pkg];
      };
}
```
```nix
# home.nix
{
  config,
  pkgs,
  utils,
  ...
}: {
  home = {
    packages = with pkgs; [
      (utils.nixGLWrap osu-lazer-bin {})
    ];
    sessionVariables = {
      EDITOR = "nano";
      VISUAL = "codium";
      XDG_DATA_DIRS = "$HOME/.nix-profile/share:$XDG_DATA_DIRS";
    };
    stateVersion = "24.05";
  };

  programs = {
    home-manager.enable = true;
  };
}
```
