From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 05 Mar 2024 08:13:39 +0000
Message-ID: <279789.c1978182430@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-1978182430
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe I have narrowed down the issue. I think it has to deal with having a LUKS partition. I boot my system, load nouveau, black screen, unplug monitor and plug it back in, enter password to decrypt LUKS, Screen comes back on boot. I have to unplug my monitor before entering the password or it does not work. Do you guys have LUKS partitions?

I am running from ZFS on top of LUKS and it works just fine and should not interfere with setting up displays. The configuration is part of initrd/unencrypted boot partition and kernel boot parameters, so it is activated long before decrypting disks

1. Are you sure you have 2014 batch of Asus PG278Q monitor?
2. The one issue I have is that sometimes after sleep/suspend I need to unplug the monitor from power (not just turn off with a button, luckily I have smart power socket, so I do that with an app instead of physically unplugging) and plug back in.
3. You seem to have nvidia card, the specific configuration I have works for AMD GPU. For AMD forcing `e` skips the failing code path in the driver as per [the linked issue](https://gitlab.freedesktop.org/drm/amd/-/issues/615#note_1987392), but you might have to locate and tweak something else for nvidia (or even noveau specifically).
