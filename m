From: "nonetrix" <nonetrix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prismlauncher is using software rendering after update
Date: Fri, 22 Mar 2024 01:18:31 +0000
Message-ID: <296277.c2014142008@nixpkgs.nixlore.dev>
In-Reply-To: <296277@nixpkgs.nixlore.dev>
References: <296277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296277#issuecomment-2014142008
X-GitHub-Login: nonetrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did find this when running glxinfo
```
DRI3 not available
failed to load driver: zink
OpenGL renderer string: llvmpipe (LLVM 17.0.6, 256 bits)
```
I am not using Zink so I am really confused why it would be trying to use Zink, I have only messed with Zink once and uninstalled it because it's just worse usually and not worth it. I can't find anything relating to Zink in my configs either I think it was on Arch anyway when I tested it out of pure curiosity 

Also only files relating to Zink at all are in Flatpak
![image](https://github.com/NixOS/nixpkgs/assets/45698918/ea5e25e9-0876-4d47-85e7-b7145d0c3f11)

I also removed flatpak completely from my system and no effect, I have zero clue why it's trying to use Zink out of all things. Seems like Zink isn't even packaged in NixOS as well. I also checked that `$MESA_LOADER_DRIVER_OVERRIDE` is not set to anything

Final edit: I figured out the issue, it is Hyprland seemingly. I had to downgrade Hyprland to one commit because of breaking changes that broke Wezterm for me and a plugin that I need for my workflow so I am basically out of luck I guess something is causing it to be incompatible with something I think I am getting into dependency hell
