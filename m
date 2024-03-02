From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add more systemd service hardening; move state dir in 24.05
Date: Sat, 02 Mar 2024 21:29:18 +0000
Message-ID: <292485.rc1510079744@nixpkgs.nixlore.dev>
In-Reply-To: <292485.rc1510020258@nixpkgs.nixlore.dev>
References: <292485@nixpkgs.nixlore.dev> <292485.rc1510020258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292485#discussion_r1510079744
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

if this path should be set in `ReadWritePaths` this is certainly a better way to do it, thanks.
still unsure on if thats the case however given the stateDirectory setup
