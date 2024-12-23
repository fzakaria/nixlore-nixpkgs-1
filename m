From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 18:13:39 +0000
Message-ID: <367113.c2560120458@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2560120458
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is not a hyprland issue at all, it's a Nix string issue. `builtins.readFile ./VERSION` reads the `\n` as well, which breaks sed's invocation, as can be seen by prepending `set -x` to the `generateVersion.sh` script:
> 
> ```shell
> Running command: /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh -c scripts/generateVersion.sh
> --- stdout ---
> 
> --- stderr ---
> + cp -fr ./src/version.h.in ./src/version.h
> + HASH=
> + git branch --show-current
> fatal: not a git repository (or any parent up to mount point /)
> Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
> + BRANCH=
> + git show
> + head -n 5
> + tail -n 1
> + sed -e 's/#//g' -e 's/\"//g'
> fatal: not a git repository (or any parent up to mount point /)
> Stopping at filesystem boundary (GIT_DISCOVERY_ACROSS_FILESYSTEM not set).
> + MESSAGE=
> + DATE=2024-12-22
> + DIRTY=dirty
> + TAG='v0.46.0
> '
> + COMMITS=
> + sed -i -e 's#@HASH@##' ./src/version.h
> + sed -i -e 's#@BRANCH@##' ./src/version.h
> + sed -i -e 's#@MESSAGE@##' ./src/version.h
> + sed -i -e 's#@DATE@#2024-12-22#' ./src/version.h
> + sed -i -e 's#@DIRTY@#dirty#' ./src/version.h
> + sed -i -e 's#@TAG@#v0.46.0
> #' ./src/version.h
> sed: -e expression #1, char 15: unterminated `s' command
> + sed -i -e 's#@COMMITS@##' ./src/version.h
> ```
> 
> This makes sense in the flake, since we do use `builtins.readFile`, but here it doesn't, since `info.tag` does not contain `\n`.

I guess what I was trying to get at, was that we could merge the version bump and handle the parsing issue in a follow up PR for fixing that issue if it's not new.
