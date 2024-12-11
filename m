From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can not nixos-install a system with `system.etc.overlay.enable = true`
Date: Wed, 11 Dec 2024 10:49:07 +0000
Message-ID: <319533.c2535505426@nixpkgs.nixlore.dev>
In-Reply-To: <319533@nixpkgs.nixlore.dev>
References: <319533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319533#issuecomment-2535505426
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this as well, a few observations:

* Locally worked around the `mktemp` error, with an `export TMPDIR=/tmp`. (didn't check root cause yet)
* Encountered another error, because mountpoints for the overlay were missing: `mkdir -p /.rw-etc/upper /.rw-etc/work` (didn't check root cause yet)
* Finally ran into `move-mount` failing, see log below.
* Notice that `nixos-install` uses `nixos-enter` under the hood and that [nixos-enter](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixos-enter/nixos-enter.sh) uses a private mount namespace + chrooting for some kind of home-brew containerization.
* There's a /etc/mtab file created before the etc activation phase. I believe that's for grub only and shouldn't cause issues here, but it's worth noting as it could interfere with some of the mounting logic here iiuc.

Not sure yet, but I suspect that the move-mount logic might not work as expected in the mount namespace? Happy on hints & tricks on how to check that effectively.

I think this is an important issue as I think it must affect at least everyone who's using etc.overlay.enable & nixos-install in tandem? It's not clear to me whether our custom code here works properly and whether it's worth it to [avoid a dependency on composefs](https://github.com/NixOS/nixpkgs/blob/37dc568acd913fb18235ba71bad8236648effe08/nixos/modules/system/etc/etc.nix#L254).

etc activation log (failing move-mount)
```
remounting /etc...
++ mktemp --directory -t nixos-etc-metadata.XXXXXXXXXX
+ tmpMetadataMount=/tmp/nixos-etc-metadata.Dg2aHgRWMX
+ mount --type erofs /nix/store/si8r2zvyfbsf0z81n3crszq8mjycd1sy-etc-metadata.erofs /tmp/nixos-etc-metadata.Dg2aHgRWMX
++ mktemp --directory -t nixos-etc.XXXXXXXXXX
+ tmpEtcMount=/tmp/nixos-etc.bh0AAE2Jh1
+ mount --bind --make-private /tmp/nixos-etc.bh0AAE2Jh1 /tmp/nixos-etc.bh0AAE2Jh1
+ mount --type overlay overlay --options lowerdir=/tmp/nixos-etc-metadata.Dg2aHgRWMX::/nix/store/jv2lvcn9083pdm2bnjb63a7chc405gm9-etc-lowerdir,relatime,redirect_dir=on,metacopy=on,upperdir=/.rw-etc/upper,workdir=/.rw-etc/work /tmp/nixos-etc.bh0AAE2Jh1
+ findmnt /etc --submounts --list --noheading --kernel --output TARGET
+ read -r mountPoint
+ /nix/store/ij0iq1jfp4zzhp32n9fh49cgns4p204x-move-mount-beneath-unstable-2023-11-26/bin/move-mount --move --beneath /tmp/nixos-etc.bh0AAE2Jh1 /etc
Moving mount
Mounting beneath top mount
Invalid argument | move-mount.c: 553: main: move_mount
Attaching mount /tmp/nixos-etc.bh0AAE2Jh1 -> /etc
Moving single attached mount
++ _status=1
++ _localstatus=1
+ umount --lazy --recursive /etc
umount: /etc: not mounted
++ _status=1
++ _localstatus=1
+ umount --lazy /tmp/nixos-etc.bh0AAE2Jh1
+ rmdir /tmp/nixos-etc.bh0AAE2Jh1
rmdir: failed to remove '/tmp/nixos-etc.bh0AAE2Jh1': Device or resource busy
```
