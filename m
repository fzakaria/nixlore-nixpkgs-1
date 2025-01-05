From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: add snapshotOnly option
Date: Sun, 05 Jan 2025 09:04:35 +0000
Message-ID: <369480.rc1903226920@nixpkgs.nixlore.dev>
In-Reply-To: <369480.rc1903163985@nixpkgs.nixlore.dev>
References: <369480@nixpkgs.nixlore.dev> <369480.rc1903163985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369480#discussion_r1903226920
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

I can't think of an example where someone might want to run `resume` or `prune` as a service. `resume` will prune according to the configured retention policy after it's done backing up just like snapshot. You can't only use `resume` on its own either since `btrbk` compares against snapshots instead of source during the backup stage meaning `snapshot` has to have run before to create snapshots that haven't been backed up yet.
