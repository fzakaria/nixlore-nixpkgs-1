From: "M1N0RM1N3R" <M1N0RM1N3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Tue, 28 May 2024 17:26:09 +0000
Message-ID: <315127.c2135767508@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2135767508
X-GitHub-Login: M1N0RM1N3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: `nixGLDefault` didn't work, `nixGLNvidia` and `nixGLNvidiaBumblebee` didn't exist in the environment, and `nixGLIntel` and `nixGLMesa` worked OK with glxinfo, but osu! is throwing out a new error.

Good morning, I was so tired I fell asleep on the couch. I just woke up, and here's what I found...
```console
~/nixgl-test
bsh ❯ nix develop --impure

~/nixgl-test via ❄️  impure (nix-shell-env) took 3s 
bsh ❯ nixGL glxinfo
name of display: :1
Error: couldn't find RGB GLX visual or fbconfig

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ nixGLNvidia glxinfo
bash: nixGLNvidia: command not found

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ nixGLNvidiaBumblebee glxinfo
bash: nixGLNvidiaBumblebee: command not found

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ nixGLIntel glxinfo
[...success!...]

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ nixGLMesa glxinfo
[...also works!...]
```
OK, so some of them work. Let's see if they will launch osu!...
```
~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ which osu!
/nix/store/jbx7aml2hjmm3jld67dp2k6d0mbia4ai-osu-lazer-bin-2024.521.2/bin/osu!

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ nixGLIntel osu!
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

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ nixGLMesa osu!
[...same as above...]

~/nixgl-test via ❄️  impure (nix-shell-env) 
bsh ❯ 
```
Aw, COME ON! The only keys I'm smashing at this rate are through frustrated Googling and copy-pasting all this from my terminal...
