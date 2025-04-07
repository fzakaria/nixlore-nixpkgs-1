From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/OCI-Containers: New option to initialise volumes
Date: Mon, 07 Apr 2025 04:51:42 +0000
Message-ID: <396677.rc2030449564@nixpkgs.nixlore.dev>
In-Reply-To: <396677.patch.2f367aadfcb6@nixpkgs.nixlore.dev>
References: <396677@nixpkgs.nixlore.dev> <396677.patch.2f367aadfcb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396677#discussion_r2030449564
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -211,24 +214,66 @@ let
> [...]
> +              tarballStream = mkOption {
> +                type = with types; str;
> +                description = "Command that writes the initialization tarball (.tar) for the volume to stdout.";
> +                example = "${pkgs.wget}/bin/wget -q0- http://my.backup.server/service/backup-latest.tar";
> +              };
> +
> +              forceInitialization = mkOption {
> +                type = with types; bool;

Let's avoid the keyword `with` when it is not required. Use `types.bool`
