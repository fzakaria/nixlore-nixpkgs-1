From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/transmission: fixes #258793
Date: Tue, 05 Dec 2023 02:51:59 +0000
Message-ID: <267319.c1839911030@nixpkgs.nixlore.dev>
In-Reply-To: <267319@nixpkgs.nixlore.dev>
References: <267319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267319#issuecomment-1839911030
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure this PR will change much, as having to use `lib.mkForce` is fine.

`mkForce` is a big hammer, it does not help to see conflicting values being set for booleans / ints, nor lists being discarded instead of merged. But most of all, I see the use of `mkDefault` as a hint that the user **might** want to tweak such setting.

> The thing that have been bothering me, is the massive amounts of systemd parameters that have been added to the service, in an attempt to satisfy the systemd security analysis (among other things). If anything should be changed, all the hardening parameters should be behind a option, which could be enabled by default.

I am the main culprit for pushing those hardening settings, I am sorry it bothers you.
Below are bits of context and rationale I can give you.

There was almost no other hardening example to follow in Nixpkgs at the time, so I did what I thought was best to provide a more secure `transmission` for everyone, a program widely used and extremely exposed to attacks. Including making Apparmor more functional into NixOS which was quite hard to get merged.

To my mind, enabling hardening by default is best achieved by using `mkDefault` on options that the user **might** want to change, or requiring to use `mkForce` on options that the user **should not** want to change outside very rare use cases. An option to switch on or off all those security options would be too extreme for me.

Maybe some lower level options could be removed to let the systemd logic apply them or not depending on the setting of more high-level options, but this is a huge cognitive overhead and a burden to check when changing them, so I prefer to set them all as shown by the best `systemd-analyze` we can come up with.

> Which as far as I know, is a issue that should be dealt with somewhere else, and more broadly for nixpkgs itself. :)

See for instance https://github.com/NixOS/nixpkgs/issues/270637
A few years ago there was also a NixOS PR or such trying to define some levels or profiles of hardening, which to my mind (someone knowing systemd options) brought more confusion than anything and is better resolved by `systemd.exec`'s "This option implies ..." documentation, but maybe this approach will be tried again and reach some level of adoption.
I should also mention my failed attempt to build some consensus around a guiding policy for `systemd-confinement`: https://discourse.nixos.org/t/nixos-policy-regarding-systemd-confinement/18976
