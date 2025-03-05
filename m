From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql-backup: add backupAllExcept option
Date: Wed, 05 Mar 2025 16:30:50 +0000
Message-ID: <386876.rc1981771021@nixpkgs.nixlore.dev>
In-Reply-To: <386876.rc1980300974@nixpkgs.nixlore.dev>
References: <386876@nixpkgs.nixlore.dev> <386876.rc1980300974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386876#discussion_r1981771021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/postgresql-backup.nix b/nixos/modules/services/backup/postgresql-backup.nix
> @@ -155,45 +162,58 @@ in
> [...]
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = cfg.backupAll -> cfg.databases == [ ];
> +        message = "config.services.postgresqlBackup.backupAll cannot be used together with config.services.postgresqlBackup.databases";
> +      }
> +      {
> +        assertion = cfg.backupAllExcept != [ ] -> cfg.databases != [ ];

Yeah, I wonder why that didn't trigger when I deployed
