From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: fix skipping of check command
Date: Thu, 11 Apr 2024 18:01:17 +0000
Message-ID: <302908.rc1561414232@nixpkgs.nixlore.dev>
In-Reply-To: <302908.patch.c650982a43ec@nixpkgs.nixlore.dev>
References: <302908@nixpkgs.nixlore.dev> <302908.patch.c650982a43ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302908#discussion_r1561414232
X-GitHub-Login: MinerSebas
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

This check is annoying, as it is valid to call `restic check` without check specific options.
You should introduce a new Option to configure whether `check` is run. (For ease of use the default value of that option can then depend on `builtins.length backup.checkOpts > 0`)
