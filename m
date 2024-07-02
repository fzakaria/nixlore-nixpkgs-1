From: "JulesdeCube" <JulesdeCube@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/redis: allow to move the state directory
Date: Tue, 02 Jul 2024 20:40:03 +0000
Message-ID: <320607.c2204375062@nixpkgs.nixlore.dev>
In-Reply-To: <320607@nixpkgs.nixlore.dev>
References: <320607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320607#issuecomment-2204375062
X-GitHub-Login: JulesdeCube
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

excuse me for the delay,

I try your proposition this weekend and it work (no need for `systemd.tmpfiles.rules`).

It have try before with only the `mount.8` command that fail when the folder don´t exist.

`fileSystems` generate the `/etc/fstab` file that is used to by [`systemd-fstab-generator`](https://www.freedesktop.org/software/systemd/man/latest/systemd-fstab-generator.html) to generate the `systemd.mount` units.

According to the `systemd.mount` it create the mounting point if it didn´t exist (see [`Where=`](https://www.freedesktop.org/software/systemd/man/latest/systemd.mount.html#Where=) )

After that the redis service set the right permission at statup.

So excuse me for this useless PR and thank for the time you take to answer me.
