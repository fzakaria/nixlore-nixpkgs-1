From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dfhack: 50.13-r1.1 -> 50.13-r3 (+ Darwin eval fix)
Date: Mon, 10 Jun 2024 14:46:17 +0000
Message-ID: <317116.c2158566475@nixpkgs.nixlore.dev>
In-Reply-To: <317116@nixpkgs.nixlore.dev>
References: <317116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317116#issuecomment-2158566475
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got past that error, and have a new one:
```
❯ nix run "github:numinit/nixpkgs?ref=dwarf-fortress-darwin#dwarf-fortress" --impure
/------------------------------------------------------------------------------\
| Hello from the nixpkgs Dwarf Fortress wrapper!                               |
|                                                                              |
| Using the following Dwarf Fortress overlay directory as NIXPKGS_DF_HOME:     |
| /Users/fmoda3/.local/share/df_osx                                            |
|                                                                              |
| If you make any changes in it, don't forget to clean it when updating the    |
| game version! We detect changes if data directories are symbolic links.      |
|                                                                              |
| Even though we do our best on our own, this script may miss some. Submit a   |
| pull request if there are any that become a problem.                         |
|                                                                              |
| We started with the following nixpkgs launch options as NIXPKGS_DF_OPTS:     |
| debug=0,fmod=0                                                               |
|                                                                              |
| If you want to try fmod over SDL_mixer, set NIXPKGS_DF_OPTS=fmod.            |
\------------------------------------------------------------------------------/
dyld[1281]: Library not loaded: @rpath/SDL.framework/Versions/A/SDL
  Referenced from: <942EED2E-C3DF-8941-0CFC-428242CBF77A> /nix/store/88rbdr0lmbdlhbs0x2xmhb4wrqclafni-dwarf-fortress-0.47.05/dwarfort.exe
  Reason: tried: '/nix/store/wv61m8x44nhjrswj91awyxcr8ha2bh4z-dwarf-fortress-env-0.47.05/libs/SDL.framework/Versions/A/SDL' (no such file), '/Library/Frameworks/SDL.framework/Versions/A/SDL' (no such file), '/System/Library/Frameworks/SDL.framework/Versions/A/SDL' (no such file, not in dyld cache)
zsh: abort      nix run "github:numinit/nixpkgs?ref=dwarf-fortress-darwin#dwarf-fortress"
```
