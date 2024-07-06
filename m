From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arma3-unix-launcher: init at 413
Date: Sat, 06 Jul 2024 17:44:02 +0000
Message-ID: <324452.c2211829907@nixpkgs.nixlore.dev>
In-Reply-To: <324452@nixpkgs.nixlore.dev>
References: <324452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324452#issuecomment-2211829907
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "wrapQtAppsHook" at /nix/store/97j69f0w2ld7bn5067q962b5z05mfj5a-source/pkgs/by-name/ar/arma3-unix-launcher/package.nix:15, did you mean "wrapGAppsHook"?'
> ```
Weird, shouldn't be doing that. Try building it with `nix-build -E 'with import <nixpkgs> {}; qt5.callPackage ./package.nix { buildDayZLauncher = true; }'`

> ```nix
>   home.packages = [
>     pkgs.arma3-unix-launcher
>     (pkgs.arma3-unix-launcher.override { buildDayZLauncher = true; })
>   ];
> ```
Interesting. I didn't think to include two instances of the package. My thought was `(pkgs.arma3-unix-launcher.override { buildDayZLauncher = true; })` would do both. New nix knowledge unlocked.
