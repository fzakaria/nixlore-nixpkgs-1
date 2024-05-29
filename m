From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Wed, 29 May 2024 20:49:11 +0000
Message-ID: <315127.c2138239255@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2138239255
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably you need to set up bumblebee

Did a quick `sudo apt install bumblebee-nvidia primus-nvidia primus-vk-nvidia` and rebooted. I think it's installed. Hopefully. Let's find out.

Console output (click to expand)
```console
~/nixgl-test 
bsh ❯ nix develop --impure

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ nu

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ nixGLNvidiaBumblebee-550.67 glxinfo
[  217.429949] [ERROR]Cannot access secondary GPU - error: [XORG] (EE) Unable to locate/open config directory: "/etc/bumblebee/xorg.conf.d"

[  217.429967] [ERROR]Aborting because fallback start is disabled.

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ sudo update-glx --config glx
[sudo] password for ps: 
sudo: update-glx: command not found

~/nixgl-test via ❄️  impure (nix-shell-env) took 5s 
nu ❯ exit

~/nixgl-test via ❄️  impure (nix-shell-env) took 3m49s 
bsh ❯ exit
exit

~/nixgl-test took 4m4s 
bsh ❯ sudo update-glx --config glx
sudo: update-glx: command not found

~/nixgl-test 
bsh ❯ nix develop --impure

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ nu

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ nixGLNvidiaBumblebee-550.67 glxinfo
[  484.369271] [ERROR]Cannot access secondary GPU - error: [XORG] (EE) Unable to locate/open config directory: "/etc/bumblebee/xorg.conf.d"

[  484.369329] [ERROR]Aborting because fallback start is disabled.

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ sudo touch /etc/bumblebee/xorg.conf.d/10-dummy.conf

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ sudo systemctl restart bumblebeed.service

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ nixGLNvidiaBumblebee-550.67 glxinfo
[  671.809143] [ERROR]Cannot access secondary GPU - error: [XORG] (EE) Failed to load module "nvidia" (module does not exist, 0)

[  671.809184] [ERROR]Aborting because fallback start is disabled.

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ sudo nano /etc/bumblebee/bumblebee.conf

~/nixgl-test via ❄️  impure (nix-shell-env) took 34s 
nu ❯ # XorgModulePath=/usr/lib/nvidia-current/xorg,/usr/lib/xorg/modules,/usr/lib/x86_64-linux-gnu/nvidia/xorg,/usr/lib/xorg/modules,/usr/lib/xorg/modules/input

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ sudo systemctl restart bumblebeed.service

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ nixGLNvidiaBumblebee-550.67 glxinfo
[...looks like it's working...]
```
Took a bit more Googling than I had hoped for, but it looks like I got it working.

> Alsa install looks good, I hope it's not another Nix specific workaround on non-NixOS.
```console
~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ nixGLNvidiaBumblebee-550.67 osu!
ALSA lib conf.c:4122:(config_file_open) cannot access file /etc/alsa/conf.d/10-samplerate.conf
ALSA lib conf.c:4042:(snd_config_hooks_call) function snd_config_hook_load returned error: No such file or directory
ALSA lib conf.c:4649:(snd_config_update_r) hooks failed, removing configuration
ALSA lib conf.c:4122:(config_file_open) cannot access file /etc/alsa/conf.d/10-samplerate.conf
ALSA lib conf.c:4042:(snd_config_hooks_call) function snd_config_hook_load returned error: No such file or directory
ALSA lib conf.c:4649:(snd_config_update_r) hooks failed, removing configuration
ALSA lib conf.c:4122:(config_file_open) cannot access file /etc/alsa/conf.d/10-samplerate.conf
ALSA lib conf.c:4042:(snd_config_hooks_call) function snd_config_hook_load returned error: No such file or directory
ALSA lib conf.c:4649:(snd_config_update_r) hooks failed, removing configuration
ALSA lib conf.c:4122:(config_file_open) cannot access file /etc/alsa/conf.d/10-samplerate.conf
ALSA lib conf.c:4042:(snd_config_hooks_call) function snd_config_hook_load returned error: No such file or directory
ALSA lib conf.c:4649:(snd_config_update_r) hooks failed, removing configuration
*** stack smashing detected ***: terminated

~/nixgl-test via ❄️  impure (nix-shell-env) took 2s 
nu ❯ which alsamixer
╭───┬───────────┬─────────────────────────────────────────────────────────────────────────────┬──────────╮
│ # │  command  │                                    path                                     │   type   │
├───┼───────────┼─────────────────────────────────────────────────────────────────────────────┼──────────┤
│ 0 │ alsamixer │ /nix/store/xqxc5fivgzbwqwg6nyw96imanvkv36nh-alsa-utils-1.2.10/bin/alsamixer │ external │
╰───┴───────────┴─────────────────────────────────────────────────────────────────────────────┴──────────╯

~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ alsamixer
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_ctl_pulse.so (/nix/store/0g7r7krqiz6g3nb3651sfa5myd9gqkzf-alsa-lib-1.2.11/lib/alsa-lib/libasound_module_ctl_pulse.so: cannot open shared object file: No such file or directory)
cannot open mixer: No such device or address
```
AARGH!

> At this point, using the AppImage version of osu! or going full NixOS seems to be easier options.

I tried to set up NixOS over a weekend. [There was just one itsy-bitsy problem.](https://github.com/M1N0RM1N3R/nixos-config/issues/1) (understatement of the eon right there)

[jaded]
After spending the whole weekend tweaking the config and waiting for any sort of useful response besides "put it in a git repo instead of a tarball" from the brick wall that is the NixOS Matrix chat, I gave up and re-installed Pop!_OS so I could actually be somewhat productive Monday; instead of spinning my wheels trying to get NixOS to put me in a friggen login screen where I can put in my friggen password, and get me into a friggen graphical environment so I can get on with my life!
[/jaded]

It'd be nice if I could actually get some sort of guidance on why this config refuses to work. Preferably in that issue I just made so I can see it instead of having it get buried in a chatroom...

*Ĝis tiam*, looks like I'm stuck on Pop.
