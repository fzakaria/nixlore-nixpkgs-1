From: "fmoda3" <fmoda3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dfhack: 50.13-r1.1 -> 50.13-r3 (+ Darwin eval fix)
Date: Sun, 16 Jun 2024 02:21:08 +0000
Message-ID: <317116.c2171015178@nixpkgs.nixlore.dev>
In-Reply-To: <317116@nixpkgs.nixlore.dev>
References: <317116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317116#issuecomment-2171015178
X-GitHub-Login: fmoda3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, still getting the same error:
```console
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
dyld[62231]: Library not loaded: @rpath/SDL.framework/Versions/A/SDL
  Referenced from: <942EED2E-C3DF-8941-0CFC-428242CBF77A> /nix/store/78ffzkjdagq1a27zknq7vc32mf9krlyd-dwarf-fortress-0.47.05/dwarfort.exe
  Reason: tried: '/nix/store/s9qagnkilsb7kys3rh1pcb1s3znjw0vj-dwarf-fortress-env-0.47.05/libs/SDL.framework/Versions/A/SDL' (no such file), '/Library/Frameworks/SDL.framework/Versions/A/SDL' (no such file), '/System/Library/Frameworks/SDL.framework/Versions/A/SDL' (no such file, not in dyld cache)
zsh: abort      nix run "github:numinit/nixpkgs?ref=dwarf-fortress-darwin#dwarf-fortress"
```
Tried to do a little digging to see why it might not be there, so first verified the error:
```console
❯ ls -l /nix/store/s9qagnkilsb7kys3rh1pcb1s3znjw0vj-dwarf-fortress-env-0.47.05/libs/SDL.framework/Versions/A/SDL
ls: /nix/store/s9qagnkilsb7kys3rh1pcb1s3znjw0vj-dwarf-fortress-env-0.47.05/libs/SDL.framework/Versions/A/SDL: No such file or directory
```
Indeed the file isn't there.  Had to go up a few levels to this:
```console
❯ ls -l /nix/store/s9qagnkilsb7kys3rh1pcb1s3znjw0vj-dwarf-fortress-env-0.47.05/libs
lrwxr-xr-x  1 root  wheel    80B Dec 31  1969 /nix/store/s9qagnkilsb7kys3rh1pcb1s3znjw0vj-dwarf-fortress-env-0.47.05/libs -> /nix/store/7y83hy9fzqaaaiapbry7kff08nwq2ka3-dwarf-fortress-base-env-0.47.05/libs
```
Following more symlinks
```console
❯ ls -l /nix/store/7y83hy9fzqaaaiapbry7kff08nwq2ka3-dwarf-fortress-base-env-0.47.05/libs
lrwxr-xr-x  1 root  wheel    71B Dec 31  1969 /nix/store/7y83hy9fzqaaaiapbry7kff08nwq2ka3-dwarf-fortress-base-env-0.47.05/libs -> /nix/store/78ffzkjdagq1a27zknq7vc32mf9krlyd-dwarf-fortress-0.47.05/libs
```
```console
❯ ls -l /nix/store/78ffzkjdagq1a27zknq7vc32mf9krlyd-dwarf-fortress-0.47.05/libs
total 0
lrwxr-xr-x  1 root  wheel    87B Dec 31  1969 SDL.framework -> /nix/store/m3ah9qn9bcf8h0zfzky1y9dp5p285zvx-SDL-1.2.15/Library/Frameworks/SDL.framework
lrwxr-xr-x  1 root  wheel    99B Dec 31  1969 SDL_image.framework -> /nix/store/pn23wj7jnjd97bfkryvkppf4cp7dmsxa-SDL_image-1.2.12/Library/Frameworks/SDL_image.framework
lrwxr-xr-x  1 root  wheel    95B Dec 31  1969 SDL_ttf.framework -> /nix/store/pjddcq6zxlnbhsxfalpg7mhrdmqvkyqs-SDL_ttf-2.0.11/Library/Frameworks/SDL_ttf.framework
lrwxr-xr-x  1 root  wheel    76B Dec 31  1969 libfmodex.dylib -> /nix/store/yk7fdmd85sh4c5fclcjgyjmsh1przvb5-fmod-4.44.64/lib/libfmodex.dylib
lrwxr-xr-x  1 root  wheel    79B Dec 31  1969 libgcc_s.1.dylib -> /nix/store/nrg2s6ksq3zy9sm0x28gf7yi7s3hbxfn-gcc-13.2.0-lib/lib/libgcc_s.1.dylib
lrwxr-xr-x  1 root  wheel    76B Dec 31  1969 libncurses.dylib -> /nix/store/j2l19sql3mc73fdmazzv8nw0jvq3hbdq-ncurses-6.4/lib/libncurses.dylib
lrwxr-xr-x  1 root  wheel    80B Dec 31  1969 libstdc++.6.dylib -> /nix/store/nrg2s6ksq3zy9sm0x28gf7yi7s3hbxfn-gcc-13.2.0-lib/lib/libstdc++.6.dylib
```
Aha, found where `SDL.framework` is supposed to be. But...
```console
❯ ls -l /nix/store/m3ah9qn9bcf8h0zfzky1y9dp5p285zvx-SDL-1.2.15/Library/Frameworks/SDL.framework
ls: /nix/store/m3ah9qn9bcf8h0zfzky1y9dp5p285zvx-SDL-1.2.15/Library/Frameworks/SDL.framework: No such file or directory
```
Going up a few levels:
```console
❯ ls -l /nix/store/m3ah9qn9bcf8h0zfzky1y9dp5p285zvx-SDL-1.2.15
total 0
dr-xr-xr-x  7 root  nixbld   224B Dec 31  1969 lib
```
and then
```console
❯ ls -l /nix/store/m3ah9qn9bcf8h0zfzky1y9dp5p285zvx-SDL-1.2.15/lib
total 1016
-r-xr-xr-x  1 root  nixbld   484K Dec 31  1969 libSDL-1.2.0.dylib
lrwxr-xr-x  1 root  nixbld    18B Dec 31  1969 libSDL.dylib -> libSDL-1.2.0.dylib
-r-xr-xr-x  1 root  nixbld   960B Dec 31  1969 libSDL.la
-r--r--r--  1 root  nixbld    12K Dec 31  1969 libSDLmain.a
-r-xr-xr-x  1 root  nixbld   1.2K Dec 31  1969 libSDLmain.la
```
`SDL_image.framework` and `SDL_ttf.framework` have similar issues.  The other 4 dylibs seem fine.
```console
❯ ls -l /nix/store/pn23wj7jnjd97bfkryvkppf4cp7dmsxa-SDL_image-1.2.12/lib
total 104
-r-xr-xr-x  1 root  nixbld    45K Dec 31  1969 libSDL_image-1.2.0.dylib
lrwxr-xr-x  1 root  nixbld    24B Dec 31  1969 libSDL_image.dylib -> libSDL_image-1.2.0.dylib
-r-xr-xr-x  1 root  nixbld   1.0K Dec 31  1969 libSDL_image.la
dr-xr-xr-x  3 root  nixbld    96B Dec 31  1969 pkgconfig
```
```console
❯ ls -l /nix/store/pjddcq6zxlnbhsxfalpg7mhrdmqvkyqs-SDL_ttf-2.0.11/lib
total 80
-r-xr-xr-x  1 root  nixbld    32K Dec 31  1969 libSDL_ttf-2.0.0.dylib
lrwxr-xr-x  1 root  nixbld    22B Dec 31  1969 libSDL_ttf.dylib -> libSDL_ttf-2.0.0.dylib
-r-xr-xr-x  1 root  nixbld   993B Dec 31  1969 libSDL_ttf.la
dr-xr-xr-x  3 root  nixbld    96B Dec 31  1969 pkgconfig
```
