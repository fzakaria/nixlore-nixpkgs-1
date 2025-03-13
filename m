From: "pokedart9001" <pokedart9001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sfxr: sdl error on launch
Date: Thu, 13 Mar 2025 23:48:37 +0000
Message-ID: <388849.c2722945154@nixpkgs.nixlore.dev>
In-Reply-To: <388849@nixpkgs.nixlore.dev>
References: <388849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388849#issuecomment-2722945154
X-GitHub-Login: pokedart9001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to being able to replicate this issue on my system, I've also been encountering issues with `SDL_Init`, particularly as I try to launch certain Steam games.

Here's a relevant crash log from Duck Game:
```
Crash Source: 
Mods apparently were not responsible for this crash.

System.TypeInitializationException: The type initializer for 'Microsoft.Xna.Framework.FNAPlatform' threw an exception. ---> System.Exception: SDL_Init failed: wayland,x11 not available
  at Microsoft.Xna.Framework.SDL2_FNAPlatform.ProgramInit (Microsoft.Xna.Framework.LaunchParameters args) [0x0029d] in <d47644ab69594beea91315ddd58c76a6>:0 
  at Microsoft.Xna.Framework.FNAPlatform..cctor () [0x008dc] in <d47644ab69594beea91315ddd58c76a6>:0 
   --- End of inner exception stack trace ---
  at (wrapper managed-to-native) System.Object.__icall_wrapper_mono_generic_class_init(intptr)
  at Microsoft.Xna.Framework.Game..ctor () [0x00177] in <d47644ab69594beea91315ddd58c76a6>:0 
  at DuckGame.MonoMain..ctor () [0x00063] in <c907f20bc12b47739b1e25290117c0e4>:0 
  at DuckGame.Main..ctor () [0x00000] in <c907f20bc12b47739b1e25290117c0e4>:0 
  at DuckGame.Program.DoMain (System.String[] args) [0x005a0] in <c907f20bc12b47739b1e25290117c0e4>:0 
  at DuckGame.Program.Main (System.String[] args) [0x0009b] in <c907f20bc12b47739b1e25290117c0e4>:0 
Last 8 Lines of Console Output:
Starting Duck Game (Windows 10 (Linux Wine v9.0))...

Date: 03/13/2025 23:17:36
Version: 1.1.7717.16376
Platform: Windows 10 (Linux Wine v9.0) (Steam Build 8782838)(SFX)
Online: 0
Mods: 
Time Played: 00:00:00 (0)
Special Code:  
FIELD FAILED
Level: null
Command Line: 
```
Specifically, `SDL_Init failed: wayland,x11 not available` appears to be the important part.
Similarly, Garry's Mod shows the message: `SDL_Init(SDL_INIT_VIDEO) failed: wayland,x11 not available` before exiting.

Prior to updating my `flake.lock` within the last week, I was able to launch these games with no problems, so that would point towards this being a regression related to some recent changes in SDL packaging. I'm gonna try to roll back my `nixpkgs` flake input to a recent commit in which this doesn't occur — if I succeed, I'll post an update about that.

Here's my system info:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.5-zen1, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source`

Coincidentally, my flake started about a year ago as a fork of @Frost-Phoenix's Hyprland Catppuccin rice (thanks, btw! 😁) so admittedly system-info-wise I might not be providing as much varied data, but I hope I've been able to provide enough additional context to this issue.
