From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add snapshotOnly option
Date: Sun, 09 Feb 2025 16:44:33 +0000
Message-ID: <369480.rc1948147039@nixpkgs.nixlore.dev>
In-Reply-To: <369480.rc1903163985@nixpkgs.nixlore.dev>
References: <369480@nixpkgs.nixlore.dev> <369480.rc1903163985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369480#discussion_r1948147039
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -185,6 +185,17 @@ in
>                    Setting it to null disables the timer, thus this instance can only be started manually.
>                  '';
>                };
> +              snapshotOnly = mkOption {

Wouldn't `snapshot --preserve` be more "useful to people who use btrbk to send incremental snapshot backups to an external drive"? `snapshot` on its own will still delete local snapshots according to the table in https://digint.ch/btrbk/doc/btrbk.1.html. Exposing a subcommand and args list might be more extendable than a single `snapshotOnly` attribute.
