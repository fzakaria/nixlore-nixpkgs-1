From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Wed, 03 Apr 2024 23:41:52 +0000
Message-ID: <292485.rc1550649036@nixpkgs.nixlore.dev>
In-Reply-To: <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.patch.d7adf9072663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1550649036
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -194,8 +194,32 @@ in {
>          ProtectHome = "true";
>          ProtectSystem = "strict";
>          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
> -        StateDirectory = "bitwarden_rs";
> +        StateDirectory = "vaultwarden";

This change is going to break preexisting vaultwarden deployments.
Please make this value dependent on the set `system.stateVersion`.
