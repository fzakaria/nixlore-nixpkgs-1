From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/switch-to-configuration: add sysinit-reactivation.target
Date: Wed, 27 Dec 2023 11:54:00 +0000
Message-ID: <271067.c1870237398@nixpkgs.nixlore.dev>
In-Reply-To: <271067@nixpkgs.nixlore.dev>
References: <271067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271067#issuecomment-1870237398
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nikstur I think there's an issue still because `systemd-setup-tmpfiles.service` calls `systemd-tmpfiles` with the `--boot` option, but this can break running systems when invoked during a switch because it also cleans up directories that were explicitly marked to be ignored for running systems.

For instance, dbus-broker fails when reloaded during a switch when I run with this patch, because its temporary files get wiped, presumably because we have lines like
```
R! /tmp/systemd-private-*
R! /var/tmp/systemd-private-*
```
in our tmpfiles config, which are supposed to be executed only during boot, but with this patch they are also executed during a switch.

I think we need a distinction between the tmpfiles invocation during bootup, which has `--boot`, and the one that we do while the system is running (like during a switch), which doesn't set `--boot`.
