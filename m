From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: escape variables in wrapper script
Date: Tue, 01 Apr 2025 14:38:13 +0000
Message-ID: <395005.rc2023000008@nixpkgs.nixlore.dev>
In-Reply-To: <395005.patch.f6885105e954@nixpkgs.nixlore.dev>
References: <395005@nixpkgs.nixlore.dev> <395005.patch.f6885105e954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395005#discussion_r2023000008
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -465,7 +465,7 @@ in
>          # set same environment variables as the systemd service
>          ${lib.pipe config.systemd.services."restic-backups-${name}".environment [
>            (lib.filterAttrs (n: v: v != null && n != "PATH"))
> -          (lib.mapAttrsToList (n: v: "${n}=${v}"))
> +          (lib.mapAttrsToList (n: v: "${n}=${lib.escapeShellArg "${v}"}"))
>            (lib.concatStringsSep "\n")

```suggestion
          lib.toShellVars
```

Would `lib.toShellVars` work for this?
