From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.ddcutil` should set up a working `ddcutil`
Date: Thu, 29 Feb 2024 03:49:37 +0000
Message-ID: <292049.c1970347258@nixpkgs.nixlore.dev>
In-Reply-To: <292049@nixpkgs.nixlore.dev>
References: <292049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292049#issuecomment-1970347258
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You're supposed to use `hardware.i2c.enable`. This gives local users access to all i2c devices, plus any other user in the `i2c` group.

OK, then that's what `programs.ddcutil.enable` should do. I was also told I had to add `pkgs.ddcutil` to `services.udev.packages`. The point is that neither of these are obvious, so they should be behind a simple switch.

With all these settings I'm still running into an [issue](https://github.com/rockowitz/ddcutil/issues/386), but that might be unrelated.
