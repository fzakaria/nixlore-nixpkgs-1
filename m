From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: allow setting repository/password via `environmentFile`
Date: Sun, 06 Apr 2025 16:20:58 +0000
Message-ID: <379474.rc2030196674@nixpkgs.nixlore.dev>
In-Reply-To: <379474.patch.6b1ffd4282ad@nixpkgs.nixlore.dev>
References: <379474@nixpkgs.nixlore.dev> <379474.patch.6b1ffd4282ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379474#discussion_r2030196674
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/restic.nix b/nixos/modules/services/backup/restic.nix
> @@ -331,10 +332,18 @@ in
> [...]
> -      assertion = (v.repository == null) != (v.repositoryFile == null);
> -      message = "services.restic.backups.${n}: exactly one of repository or repositoryFile should be set";
> -    }) config.services.restic.backups;
> +    assertions = lib.flatten (
> +      lib.mapAttrsToList (n: v: [
> +        {
> +          assertion = ((v.repository == null) != (v.repositoryFile == null)) || (v.environmentFile != null);
> +          message = "services.restic.backups.${n}: exactly one of repository or repositoryFile should be set";

```suggestion
          message = "services.restic.backups.${n}: exactly one of repository, repositoryFile or environmentFile must be set";
```
