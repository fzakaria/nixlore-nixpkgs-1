From: "UncleGravity" <UncleGravity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: zfs snapshots appear empty to restic and prepare/cleanup commands
Date: Tue, 08 Jul 2025 12:57:49 +0000
Message-ID: <415635.c3048856134@nixpkgs.nixlore.dev>
In-Reply-To: <415635@nixpkgs.nixlore.dev>
References: <415635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415635#issuecomment-3048856134
X-GitHub-Login: UncleGravity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know if this will work for anybody else, but I have almost the exact use case. I found that running `ls <snapshot>` just after creating the snapshot in backupPrepareCommand somehow makes the problem go away.  It works without having to set `PrivateTmp`.
```nix
backupPrepareCommand = "
  ${pkgs.zfs}/bin/zfs snapshot ${config.fileSystems."/persist".device}@backup
  ls /persist/.zfs/snapshot/backup
";
```
Not sure why accessing it with `ls` would be any different than whatever restic is doing to access the mount. This don't actually "solve" the problem but just wanted to add another data point here.
