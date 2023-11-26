From: "pongo1231" <pongo1231@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] distrobox: 1.5.0.2 -> 1.6.0.1
Date: Sun, 26 Nov 2023 19:20:45 +0000
Message-ID: <268800.c1826873953@nixpkgs.nixlore.dev>
In-Reply-To: <268800@nixpkgs.nixlore.dev>
References: <268800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268800#issuecomment-1826873953
X-GitHub-Login: pongo1231
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My guess is that there are just too many symlinks in the entire chain here:
> 
> ```shell
> » where distrobox-init
> /etc/profiles/per-user/pschmitt/bin/distrobox-init
> » ls -l /etc/profiles/per-user/pschmitt/bin/distrobox-init
> lrwxrwxrwx 2 root root 80  1. Jan 1970  /etc/profiles/per-user/pschmitt/bin/distrobox-init -> /nix/store/gwmsb1lpc1a0jvb2dc6yf7g27lv0662a-home-manager-path/bin/distrobox-init
> » ls -l /nix/store/gwmsb1lpc1a0jvb2dc6yf7g27lv0662a-home-manager-path/bin/distrobox-init
> lrwxrwxrwx 2 root root 80  1. Jan 1970  /nix/store/gwmsb1lpc1a0jvb2dc6yf7g27lv0662a-home-manager-path/bin/distrobox-init -> /nix/store/cci7i1s0pfdnpwva68plrbspcnza37bv-distrobox-1.6.0.1/bin/distrobox-init
> » ls -l /nix/store/cci7i1s0pfdnpwva68plrbspcnza37bv-distrobox-1.6.0.1/bin/distrobox-init
> -r-xr-xr-x 20 root root 64968  1. Jan 1970  /nix/store/cci7i1s0pfdnpwva68plrbspcnza37bv-distrobox-1.6.0.1/bin/distrobox-init
> ```
> The CRI might not handle this all too well, as in if the symlink does get bind-mounted directly into the container that would explain why it not having access to /nix makes this fail.

True. So it tries to resolve the symlink from inside the container which will necessitate us mapping `/nix` like your proposed patch does.

> These paths wouldn't get gc'd away since the package would still be installed.

Say `/usr/bin/entrypoint` is mapped directly to `/nix/store/dcsb9bp11rzn0s6zc52cbvryhyx2ccmp-distrobox-1.6.0.1/bin/distrobox-init`. And then some time later either one of the inputs or the distrobox derivation itself is changed and results in a new store path. Without any gcroots pointing to the old path, the gc would eventually clean it up, thus resulting in `/usr/bin/entrypoint` pointing at an invalid path. Unless I'm misunderstanding something.
