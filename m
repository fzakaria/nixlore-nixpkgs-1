From: "DrymarchonShaun" <DrymarchonShaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sat, 06 Jul 2024 17:36:48 +0000
Message-ID: <324452.c2211828230@nixpkgs.nixlore.dev>
In-Reply-To: <324452@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#issuecomment-2211828230
X-GitHub-Login: DrymarchonShaun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Move the default.nix and the patch files from `pkgs/games/arma3-unix-launcher` to `pkgs/by-name/ar/arma3-unix-launcher`, remove the change to all-packages.nix (This is the older methodology, and the newer one is what I'm suggesting) You'd also want to rename `default.nix` to `package.nix`.

Hmm. building after moving everything as suggested errors out with
```
evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "wrapQtAppsHook" at /nix/store/97j69f0w2ld7bn5067q962b5z05mfj5a-source/pkgs/by-name/ar/arma3-unix-launcher/package.nix:15, did you mean "wrapGAppsHook"?'
```
I was using `libsForQt5.callpackage` before, I'm assuming that's the cause?

> 2. DayZ build is working now, but it looks like it replaces arma3 instead of being an additional executable that is compiled. Are there build flags or steps that can be taken so that DayZ & Arma are built together and not overlapping each other?

As far as I can tell, the way cmake is set up, it's build one or the other. I did just test and this seems to work fine 
```nix
  home.packages = [
    pkgs.arma3-unix-launcher
    (pkgs.arma3-unix-launcher.override { buildDayZLauncher = true; })
  ];
```
The executables are separate, `arma3-unix-launcher` and `dayz-linux-launcher`.
