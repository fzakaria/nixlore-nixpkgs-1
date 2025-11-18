From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/restic: zfs snapshots appear empty to restic and prepare/cleanup commands
Date: Tue, 18 Nov 2025 21:58:01 +0000
Message-ID: <415635.c3549596369@nixpkgs.nixlore.dev>
In-Reply-To: <415635@nixpkgs.nixlore.dev>
References: <415635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/415635#issuecomment-3549596369
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd recommend to do:

```
systemd.services."restic-backups-foo" = {
  serviceConfig = {
    PrivateTmp = lib.mkForce false;
    # Remove after verifying that restic can indeed see the files
    ExecStart = lib.mkAfter (pkgs.writeShellScript "zfs-bug.sh" ''
      ls "/my/snap/dir"
    '');
  };
}
```
