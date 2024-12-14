From: "tom-kuca" <tom-kuca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: clear executable cache after entering chroot
Date: Sat, 14 Dec 2024 21:33:47 +0000
Message-ID: <355269.c2543350801@nixpkgs.nixlore.dev>
In-Reply-To: <355269@nixpkgs.nixlore.dev>
References: <355269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355269#issuecomment-2543350801
X-GitHub-Login: tom-kuca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run into the issue, [the patch](https://github.com/NixOS/nixpkgs/pull/355269#issuecomment-2527527467) didn't fix it for me. 

Command:
```
sudo ./result/bin/nixos-install --flake '.#voyager' --verbose --debug
```

Output:
```
+ nixos-enter --root /mnt -c '      set -e
      # Clear the cache for executable locations. They were invalidated by the chroot.
      hash -r
      # Create a bind mount for each of the mount points inside the target file
      # system. This preserves the validity of their absolute paths after changing
      # the root with `nixos-enter`.
      # Without this the bootloader installation may fail due to options that
      # contain paths referenced during evaluation, like initrd.secrets.
      # when not root, re-execute the script in an unshared namespace
      mount --rbind --mkdir / "$mountPoint"
      mount --make-rslave "$mountPoint"
      /run/current-system/bin/switch-to-configuration boot
      umount -R "$mountPoint" && (rmdir "$mountPoint" 2>/dev/null || true)'
perl: warning: Setting locale failed.
... perl complains ...
/nix/var/nix/profiles/system/sw/bin/bash: line 10: mount: command not found
```

I see the same error without the patch, only on line 8.

I'm on arch linux. I run into it when I tried to setup a new system using `disko-install`, later I tried `nixos-install` directly.
