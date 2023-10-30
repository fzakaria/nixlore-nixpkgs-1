From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-container: add /run to squashfs
Date: Mon, 30 Oct 2023 13:57:31 +0000
Message-ID: <264276.c1785260314@nixpkgs.nixlore.dev>
In-Reply-To: <264276@nixpkgs.nixlore.dev>
References: <264276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264276#issuecomment-1785260314
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a pre-created directory probably doesn't hurt anything, but I've never run into an issue with `/run` getting created and I've run a variant of this squashfs image for many months.

```
─❯ git log --max-count 1 --oneline 
63678e9f3d3a (HEAD -> nixos-unstable, upstream/nixos-unstable) Merge pull request #263491 from marsam/update-plpgsql_check

─❯ lxc image import --alias nixos/test $(nix-build -A lxdContainerMeta.x86_64-linux ./nixos/release.nix)/tarball/nixos-system-x86_64-linux.tar.xz $(nix-build -A lxdContainerImageSquashfs.x86_64-linux ./nixos/release.nix)
Image imported with fingerprint: 0236ccea0f1860fe32f65b3a1a227d4119118718be1ce746ef010985c686ce1b

─❯ lxc launch nixos/test t1 --ephemeral
Creating t1
Starting t1                               

─❯ lxc exec t1 ls /run
agetty.reload  booted-system  current-system  dhcpcd  lock  mount  nscd        systemd	user  wrappers
binfmt	      credentials    dbus	``     keys    log   nixos  resolvconf  udev	utmp

─❯ lxc --version
5.18
```
