From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Mon, 11 Mar 2024 15:22:57 +0000
Message-ID: <292485.rc1519907571@nixpkgs.nixlore.dev>
In-Reply-To: <292485.rc1510020258@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.rc1510020258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1519907571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/vaultwarden/default.nix b/nixos/modules/services/security/vaultwarden/default.nix
> @@ -196,6 +196,31 @@ in {
>          AmbientCapabilities = "CAP_NET_BIND_SERVICE";
>          StateDirectory = "bitwarden_rs";
>          StateDirectoryMode = "0700";
> +        RemoveIPC = true;
> +        NoNewPrivileges = true;
> +        CapabilityBoundingSet = "";
> +        SystemCallFilter = [ "@system-service" ];
> +        ReadWritePaths = [ "/var/lib/bitwarden_rs" ];

> `cfg.config.DATA_FOLDER` isn't always going to exist right? I for one [don't set it](https://github.com/nu-nu-ko/crystal/blob/main/mods/services/vaultwarden.nix?rgh-link-date=2024-03-09T07%3A16%3A10Z#L23).

It should always exist https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/vaultwarden/default.nix#L28 https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/security/vaultwarden/default.nix#L206



> `configENV` seems to assume its the default path as does the backup service.

I want to go away from that because bitwarden_rs is no longer true and I already run it with the data directory being /var/lib/vaultwarden.

> should I make a separate commit to attempt to address this?

Please squash



> maybe the [template env](https://github.com/dani-garcia/vaultwarden/blob/main/.env.template?rgh-link-date=2024-03-09T07%3A16%3A10Z) file should also be linked in the `config` options description as well

yes, sure
