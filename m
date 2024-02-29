From: "gayafhannah" <gayafhannah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS import hanging at boot
Date: Thu, 29 Feb 2024 09:08:16 +0000
Message-ID: <292293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292293
X-GitHub-Login: gayafhannah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/fdfe8b3a0cb581dc2ba28258cb56fd7c9217d9c2/nixos/modules/tasks/filesystems/zfs.nix#L74
The awk command to find the state of a particular zpool has incomplete regex(`/pool: $pool/`) that can match early on similarly named zpools.

An example is having two pools, named `solid` and `solid_old`, where solid_old is reported as unavailable due do missing vdevs.
With the following in your nixos configuration:
`boot.zfs.extraPools = [ "solid" ];`
What can happen is when that regex is searching for `solid` in the list of zpools and checking if it's available, is it instead matches with `solid_old`, who's state is `UNAVAIL` and is forced to wait until it times out as the script thinks `solid` isn't able to be imported yet.

An example of what this will show in the journalctl logs is:
`zfs-import-solid-start[1566]: Pool solid in state UNAVAIL, waiting`
Repeated once every second, for a whole minute.

The zpool will eventually import after the timeout completes, however waiting for the timeout does still increase boot times by a full minute for no valid reason(in this case).

This could be solved by changing `/pool: $pool/` to `/pool: $pool$/` in the line referenced above.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/292293
