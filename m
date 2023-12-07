From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bpool for grub files in zfsroot test
Date: Thu, 07 Dec 2023 11:41:17 +0000
Message-ID: <262982.c1845193141@nixpkgs.nixlore.dev>
In-Reply-To: <262982@nixpkgs.nixlore.dev>
References: <262982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262982#issuecomment-1845193141
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused why `-o compatibility=grub2` works. According to the [ZFS documentation](https://openzfs.github.io/openzfs-docs/man/master/7/zpool-features.7.html#Compatibility_feature_sets) the `compatibility` filename is either an absolute path or a relative path to `/etc/zfs/compatibility.d` or `/usr/share/zfs/compatibility.d`. `grub2` is not an absolute path and we don't have anything at `/etc/zfs/compatibility.d` or `/usr/share/zfs/compatibility.d`. I guess there must be some undocumented behaviour that allows this somehow.
