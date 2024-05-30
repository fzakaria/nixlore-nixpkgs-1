From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: osu-lazer-bin-2024.521.2 fails to launch; "No usable renderer was found!" error in logs
Date: Thu, 30 May 2024 07:25:31 +0000
Message-ID: <315127.c2138854934@nixpkgs.nixlore.dev>
In-Reply-To: <315127@nixpkgs.nixlore.dev>
References: <315127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315127#issuecomment-2138854934
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ~/nixgl-test via ❄️  impure (nix-shell-env) 
nu ❯ alsamixer
ALSA lib dlmisc.c:339:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_ctl_pulse.so (/nix/store/0g7r7krqiz6g3nb3651sfa5myd9gqkzf-alsa-lib-1.2.11/lib/alsa-lib/libasound_module_ctl_pulse.so: cannot open shared object file: No such file or directory)
cannot open mixer: No such device or address

Ah crap, so it is another nix thing on non-NixOS just not working.

I'll check out your nixos config in a vm in a few days, that seems to be easier to get it working than nix osu! on any other distro.

Does it work in a vm for you, but not work on bare metal? In that case, the most common problem is trying to use the vm's hardware-configuration.nix for the bare metal's hardware config. If this is the case, just reinstall NixOS (since you said you cant even get into a tty, seems easier than messing with chroot), clone your nixos-config, `cp /etc/nixos/hardware-configuration.nix nixos-config/nixos/hardware-configuration.nix` then rebuild.
