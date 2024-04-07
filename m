From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dwarf-fortress: update to 50
Date: Sun, 07 Apr 2024 07:20:59 +0000
Message-ID: <300402.c2041347798@nixpkgs.nixlore.dev>
In-Reply-To: <300402@nixpkgs.nixlore.dev>
References: <300402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300402#issuecomment-2041347798
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ncfavier re: audio

I compared my Steam directory vs. the vanilla DF data directory, and there's barely any sound in vanilla compared to the Steam version. It's the same way in 50.11 too. Strange about song_game.ogg not playing though...it plays on prior versions like 0.47.05.

I assume your menu looks like this?

![Screenshot_20240407_001626](https://github.com/NixOS/nixpkgs/assets/369111/8b250fba-fe7c-47c6-97f6-6691d0c3f7e3)

If I export `NIXPKGS_DF_OPTS=fmod` then the menu finally says:

![Screenshot_20240407_001540](https://github.com/NixOS/nixpkgs/assets/369111/87bccae4-8b04-41b8-bb69-13871b464b02)

Yet there's no audio at all... a couple friends with some non-NixOS linux setups will try it and see if it's broken without the packaging. Or worst case, I can do a qemu vm or something.

re: `double free or corruption (out)` I haven't reproduced this, although I _have_ seen division by zero errors when using dfhack on exit; it was enough to force an `exit 0` from the `expect` scripts after it prints what we expect, because exiting can be slightly broken in general...
