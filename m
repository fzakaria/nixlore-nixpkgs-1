From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bpool for grub files in zfsroot test
Date: Mon, 23 Oct 2023 17:45:57 +0000
Message-ID: <262982.c1775706951@nixpkgs.nixlore.dev>
In-Reply-To: <262982@nixpkgs.nixlore.dev>
References: <262982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262982#issuecomment-1775706951
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably just get rid of zfs support in grub

This probably isn't advisable because the [openzfs-docs](https://openzfs.github.io/openzfs-docs/Getting%20Started/NixOS/Root%20on%20ZFS.html) instructions for root on ZFS still include a ZFS bpool for grub (for all distros; not just NixOS).

Given that, I'm tempted to say we should just use `-o compatibility=grub2`, or otherwise do the bpool style steup in our installer test. Not because I think it's a good idea to set a system up that way, but because there will be people who do. So we probably want to support it.
