From: "xieve" <xieve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: automatic-ripping-machine
Date: Sun, 03 Aug 2025 18:10:34 +0000
Message-ID: <370710.c3148609147@nixpkgs.nixlore.dev>
In-Reply-To: <370710@nixpkgs.nixlore.dev>
References: <370710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370710#issuecomment-3148609147
X-GitHub-Login: xieve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just remembered why I didn't use `fstab`: it only accepts device paths as specifiers, ie. I can't apply a setting to an entire device class like with udev. Adding the `users` option to the systemd automount command should do the trick though, I'll implement that. You shouldn't have `exec` in your mount options and you don't need `user`, `[ "defaults" "users" ]` should suffice. (`users` implies `noexec` by default, which is very reasonable).

> `ARM: ERROR: eject: devtmpfs: not found mountpoint or device with the given name`.

Sounds like the device is unmounted successfully before eject is called (with the mountpoint, not the device path, as argument).

Edit: That makes a lot of sense, since ARM assumes there is an `fstab` entry for every single optical drive, in which case specifying a mountpoint would still work even though nothing was mounted to it. I'll have to fix this on the Python side of things (but it is an easy fix). Thank you for the investigation!
