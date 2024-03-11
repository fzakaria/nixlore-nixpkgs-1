From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Mon, 11 Mar 2024 15:28:26 +0000
Message-ID: <292485.rc1519916654@nixpkgs.nixlore.dev>
In-Reply-To: <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1519916654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -217,6 +277,27 @@ in {
>          User = mkDefault user;
>          Group = mkDefault group;
>          ExecStart = "${pkgs.bash}/bin/bash ${./backup.sh}";
> +        ReadOnlyDirectories = mkIf (!hasPrefix "/var/lib/bitwarden_rs" cfg.backupDir) [ "/var/lib/bitwarden_rs" ];

As you wrote earlier, we can't easily access the default value of DATA_FOLDER. Can we maybe use configEnv.DATA_FOLDER?

And also update systemd.services.backup-vaultwarden to use that?
