From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: drop gnome2.GConf dependency
Date: Mon, 09 Sep 2024 19:33:25 +0000
Message-ID: <340633.c2338922180@nixpkgs.nixlore.dev>
In-Reply-To: <340633@nixpkgs.nixlore.dev>
References: <340633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340633#issuecomment-2338922180
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all: If any one or two games require this, then they should use the override options. We need to stop that the steam fhs is a trash pile for all libraries anyone can ever need. 

How is a normal user supposed to figure out what dependency is missing from a game and add that to `extraPackages`? Is this a well documented process?

I would consider myself a relatively advanced nix user, but I've never found any relevant documentation on this. Whenever I have found a Steam game that has a Linux version that doesn't work correctly, the only options I had were either to force enable Steam's Linux runtime in the individual game's settings, or if that failed then force the use of Proton with the Windows version of the game.

This seemingly also requires each user to independently troubleshoot these missing dependencies, wasting time solving a problem that others have likely already solved.

One potential solution (in addition to better documentation) would be to create a nixos option where a list of game names may be specified from a set where each entry maps to that game's required dependencies.

Perhaps something like the following:
``` nix
programs.steam = {
  enable = true;
  gameCompat = [
    "Quaver"
    "Mark of the Ninja: Remastered"
    "Dead Cells"
    "Valheim"
  ];
};
```

And it might be implemented something like this:
``` nix
let
  cfg = config.programs.steam;

  # could be defined in another file and `import`ed
  compatLibs = {
    "Quaver" = [
      # required dependencies
    ];
    "Mark of the Ninja: Remastered" = [
      # required dependencies
    ];
    # etc
  };

  gameCompatPackages = builtins.concatMap (game: builtins.getAttr game compatLibs) cfg.gameCompat;
in
{
  options.programs.steam = {
    gameCompat = lib.mkOption {
      type = lib.types.listOf (lib.types.enum (builtins.attrNames compatLibs));
      default = [ ];
      example = [ "Stardew Valley" ];
      description = ''
        Adds dependencies required by the specified games.

        Only relevant for native Linux games, not Windows games run under Proton.
      '';
    };

    # `gameCompatPackages` could then be combined with `extraPackages`
    package = lib.mkOption {
      # code omitted
      apply = steam: steam.override (prev: {
          # code omitted
          extraPkgs = p: (
            cfg.extraPackages
              ++ gameCompatPackages
              ++ lib.optionals (prev ? extraPkgs) (prev.extraPkgs p)
          );
          # code omitted
      });
    };
  };
}
```
> Then https://github.com/NixOS/nixpkgs/issues/39976 and I think the required daemon for gconf is gone for years, so it doesn't even work. (Can't find the comment though) 

> > Those libraries have been deprecated for 10+ years and require daemons that no-one has running these days.
> 
> https://github.com/NixOS/nixpkgs/pull/322599

Deprecated libraries may still be required by something; "deprecated" is in no way equivalent to "unused".

If the daemon is gone, that _could_ mean that anything that would break from GConf being removed is already broken, but not necessarily. It may be possible that a program may dynamically link against the GConf library, crashing due to the linker being unable to find the library, but if the library is present and the function call returns an error due to the daemon not being available, perhaps another fallback code path is taken that doesn't require GConf (this is really more so a fault with dynamic linking).

This is why it would be best to know why exactly GConf was added in the first place; we would be able to test whether what required it still does at all (whether some game or steam itself), and if it is still required, whether the dependant is important enough. Consider the principle of [Chesterton's fence](https://en.wikipedia.org/wiki/Chesterton%27s_fence); it's always best to understand why something is the way it is before changing or removing it.
