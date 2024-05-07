From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zfs passphrase caching between zpools
Date: Tue, 07 May 2024 12:48:04 +0000
Message-ID: <309823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309823
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, encrypted pools in `boot.zfs.extraPools` all have separate prompts for passphrase even if all of them use the same passphrase.

### Expected behavior
If all zpools have the same passphrase then it should be enough to enter it just once during boot.

### Additional context
`zfs load-key -a` already does that.
`systemd-ask-password` has password caching between multiple executions, I guess this would be the preferred choice.

As a workaround in old NixOS stage1, I've been doing
```
zpool import -a
zfs load-key -a
```
in `postBootCommands`.

I've noticed [this](https://github.com/NixOS/nixpkgs/blob/93b671be0f654063b3aaf811f8b8132ed733f174/nixos/modules/tasks/filesystems/zfs.nix#L614) but I think it runs between imports so it's aware of only one encrypted pool per run.

### Notify maintainers

@raitobezarius @ElvishJerricco

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309823
