From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-repart: add support for repeating settings
Date: Fri, 14 Mar 2025 16:17:56 +0000
Message-ID: <389826.c2725161117@nixpkgs.nixlore.dev>
In-Reply-To: <389826@nixpkgs.nixlore.dev>
References: <389826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389826#issuecomment-2725161117
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's documented in the docs you quoted:

> Note that this setting is only taken into account when --generate-fstab= is specified on the systemd-repart command line.


repart doesn't do any mounting.  `MountPoints` is only used when `--generate-fstab` is specified. Which doesn't mount anything. It just creates an `/etc/fstab` in the target image that `systemd-repart` builds. 

In NixOS we build `/etc/fstab` using the `fileSystems` nixos module.   So these two things conflict.

However I  guess you could use `--generate-fstab` to generate an `/etc/fstab` in the target image. We just don't do that now. as  we use the `fileSystems` module to generate `/etc/fstab` at the moment.
