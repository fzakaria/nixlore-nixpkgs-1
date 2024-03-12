From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Tue, 12 Mar 2024 07:20:42 +0000
Message-ID: <292485.rc1520964611@nixpkgs.nixlore.dev>
In-Reply-To: <292485.rc1519916654@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.rc1519916654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1520964611
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -217,6 +277,27 @@ in {
>          User = mkDefault user;
>          Group = mkDefault group;
>          ExecStart = "${pkgs.bash}/bin/bash ${./backup.sh}";
> +        ReadOnlyDirectories = mkIf (!hasPrefix "/var/lib/bitwarden_rs" cfg.backupDir) [ "/var/lib/bitwarden_rs" ];

Alright seems to work for my use case ( after moving /var/lib/bitwarden_rs to /var/lib/vaultwarden of course ) but would appreciate some testing of the the backup service from someone who had already been using it.
