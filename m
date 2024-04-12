From: "kai-tub" <kai-tub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: fix skipping of check command
Date: Fri, 12 Apr 2024 22:25:41 +0000
Message-ID: <302908.rc1563285439@nixpkgs.nixlore.dev>
In-Reply-To: <302908.rc1561414232@nixpkgs.nixlore.dev>
References: <302908@nixpkgs.nixlore.dev> <302908.rc1561414232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302908#discussion_r1563285439
X-GitHub-Login: kai-tub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -298,7 +298,9 @@ in
>              doBackup = (backup.dynamicFilesFrom != null) || (backup.paths != null && backup.paths != []);
>              pruneCmd = optionals (builtins.length backup.pruneOpts > 0) [
>                (resticCmd + " forget --prune " + (concatStringsSep " " backup.pruneOpts))
> -              (resticCmd + " check " + (concatStringsSep " " backup.checkOpts))
> +            ];
> +            checkCmd = optionals (builtins.length backup.checkOpts > 0) [
> +                (resticCmd + " check " + (concatStringsSep " " backup.checkOpts))
>              ];

:man_facepalming: I completely forgot the 'default' check version. I have added a `runCheck` option that defaults to `length backups.checkOpts > 0`.
