From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Sat, 09 Mar 2024 07:16:10 +0000
Message-ID: <292485.rc1518505741@nixpkgs.nixlore.dev>
In-Reply-To: <292485.rc1510020258@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.rc1510020258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1518505741
X-GitHub-Login: fsnkty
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

`cfg.config.DATA_FOLDER` isn't always going to exist right? I for one [don't set it](https://github.com/nu-nu-ko/crystal/blob/main/mods/services/vaultwarden.nix#L23).
doesn't setting it break this service module in other ways? `configENV` seems to assume its the default path as does the backup service.

should I make a separate commit to attempt to address this?

maybe the [template env](https://github.com/dani-garcia/vaultwarden/blob/main/.env.template) file should also be linked in the `config` options description as well

for now I'm going to drop this line entirely as I'm yet to run into issues without it and was already unsure of its importance here.
