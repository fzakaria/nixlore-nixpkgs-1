From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: fix backupDir assertion and clarify message
Date: Sat, 02 Mar 2024 19:28:01 +0000
Message-ID: <278948.rc1510025699@nixpkgs.nixlore.dev>
In-Reply-To: <278948.patch.a65d88feee3c@nixpkgs.nixlore.dev>
References: <278948@nixpkgs.nixlore.dev> <278948.patch.a65d88feee3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278948#discussion_r1510025699
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -168,8 +168,8 @@ in {
>  
>    config = mkIf cfg.enable {
>      assertions = [ {
> -      assertion = cfg.backupDir != null -> cfg.dbBackend == "sqlite";
> -      message = "Backups for database backends other than sqlite will need customization";
> +      assertion = cfg.backupDir == null -> cfg.dbBackend == "sqlite";
> +      message = "Backups for database backends other than sqlite need backupDir to be set";

```suggestion
      message = "Backups for database backends other than sqlite need services.vaultwarden.backupDir to be set";
```
