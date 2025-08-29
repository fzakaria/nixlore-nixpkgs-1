From: "reedkrantz" <reedkrantz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: zfs snapshots appear empty to restic and prepare/cleanup commands
Date: Fri, 29 Aug 2025 16:21:53 +0000
Message-ID: <415635.c3237578794@nixpkgs.nixlore.dev>
In-Reply-To: <415635@nixpkgs.nixlore.dev>
References: <415635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415635#issuecomment-3237578794
X-GitHub-Login: reedkrantz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know if this will work for anybody else, but I have almost the exact use case. I found that running `ls <snapshot>` just after creating the snapshot in backupPrepareCommand somehow makes the problem go away. It works without having to set `PrivateTmp`.
>
> backupPrepareCommand = "
>   ${pkgs.zfs}/bin/zfs snapshot ${config.fileSystems."/persist".device}@backup
>   ls /persist/.zfs/snapshot/backup
> ";
>
> Not sure why accessing it with `ls` would be any different than whatever restic is doing to access the mount. This don't actually "solve" the problem but just wanted to add another data point here.

This was the first thing I tried as a debugging step and it didn't solve the problem for me I had to run `ls` outside of the sandboxed systemd service. So that's interesting that it worked for you. Maybe I can update and try again.

> I found an instance of a similar, possibly related issue with borgbackup, not on NixOS. So this seems possibly related to ZFS and/or the snapshot command itself. Link: https://forums.truenas.com/t/borg-backup-and-issues-with-zfs-snapshot-content-only-available-after-some-delay/39392

This might be related. I found that adding delays or running the backup twice did not work. Only attempting to access a snapshot from outside a sandboxed systemd service told zfs to do it's thing.

To be clear my issue is not related to restic (as a package) at all. It's a weird quirk between zfs and how restic's nixos options configure the systemd service. It's possible this is even a bug in zfs or systemd.
