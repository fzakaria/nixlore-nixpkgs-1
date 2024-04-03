From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Wed, 03 Apr 2024 17:45:37 +0000
Message-ID: <292485.rc1550201470@nixpkgs.nixlore.dev>
In-Reply-To: <292485.rc1519916654@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.rc1519916654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1550201470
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

> Going to test this but not super sure I follow sorry, assuming we also want to move to `/var/lib/vaultwarden` as the default?

Eventually yes. 

> though wont that break current uses?

Yeah, it will be a breaking change.



> also don't understand the logic behind squashing this change into the additional hardening one as they seem like fairly separate concerns with varying influences on potential issues

That should be a separate commit, yes. I only want to have it ready when we switch the default.
