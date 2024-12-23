From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprland: 0.46.1 -> 0.46.2; hyprland-qtutils: init at 0.1.1
Date: Mon, 23 Dec 2024 18:31:08 +0000
Message-ID: <367113.c2560139552@nixpkgs.nixlore.dev>
In-Reply-To: <367113@nixpkgs.nixlore.dev>
References: <367113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367113#issuecomment-2560139552
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As you can see I got Hyprland (which includes hyprctl) in a `nix shell`, so this PR's Hyprland package should take precedence.
> 
> > ```shell
> > nix shell github:nixos/nixpkgs/refs/pull/367113/merge#hyprland                      
> > ```

That's not how it works. Hyprctl, no matter where you got it from, will always get the version of the *currently running* Hyprland. Even if the one you shelled is newer. So I would recheck that.

Besides, running trying the same `set -x` in this PR yields this log

```bash
Running command: /nix/store/p6k7xp1lsfmbdd731mlglrdj2d66mr82-bash-5.2p37/bin/sh -c scripts/generateVersion.sh
--- stdout ---

--- stderr ---
+ cp -fr ./src/version.h.in ./src/version.h
+ HASH=0bd541f2fd902dbfa04c3ea2ccf679395e316887
+ BRANCH=v0.46.2-b
+ MESSAGE='version: bump to 0.46.2'
+ DATE=2024-12-19
+ DIRTY=
+ TAG=v0.46.2
+ COMMITS=0bd541f2fd902dbfa04c3ea2ccf679395e316887
+ sed -i -e 's#@HASH@#0bd541f2fd902dbfa04c3ea2ccf679395e316887#' ./src/version.h
+ sed -i -e 's#@BRANCH@#v0.46.2-b#' ./src/version.h
+ sed -i -e 's#@MESSAGE@#version: bump to 0.46.2#' ./src/version.h
+ sed -i -e 's#@DATE@#2024-12-19#' ./src/version.h
+ sed -i -e 's#@DIRTY@##' ./src/version.h
+ sed -i -e 's#@TAG@#v0.46.2#' ./src/version.h
+ sed -i -e 's#@COMMITS@#0bd541f2fd902dbfa04c3ea2ccf679395e316887#' ./src/version.h

```

and the resulting `src/version.h` file:

```c
#pragma once
#define GIT_COMMIT_HASH    "0bd541f2fd902dbfa04c3ea2ccf679395e316887"
#define GIT_BRANCH         "v0.46.2-b"
#define GIT_COMMIT_MESSAGE "version: bump to 0.46.2"
#define GIT_COMMIT_DATE    "2024-12-19"
#define GIT_DIRTY          ""
#define GIT_TAG            "v0.46.2"
#define GIT_COMMITS        "0bd541f2fd902dbfa04c3ea2ccf679395e316887"
```
