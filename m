From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add snapshotOnly option
Date: Sun, 09 Feb 2025 17:05:01 +0000
Message-ID: <369480.rc1948150444@nixpkgs.nixlore.dev>
In-Reply-To: <369480.rc1903163985@nixpkgs.nixlore.dev>
References: <369480@nixpkgs.nixlore.dev> <369480.rc1903163985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369480#discussion_r1948150444
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -185,6 +185,17 @@ in
>                    Setting it to null disables the timer, thus this instance can only be started manually.
>                  '';
>                };
> +              snapshotOnly = mkOption {

`snapshot` will delete local _snapshots_ according to `snapshot_preserve` and `snapshot_preserve_min` which is the same behavior as `run`.  If you don't want _snapshots_ to be deleted at all you could set `snapshot_preserve_min` to `all`. Retention policy for *backups* is configured with `target_preserve` and `target_preserve_min`. I would assume that people would want their _backups_ to last longer than local _snapshots_ hence they can set different retention policies.

Also, `snapshot` will not delete any _snapshots_ that are yet to be backed up to the _target_ despite what the retention policy may imply.
