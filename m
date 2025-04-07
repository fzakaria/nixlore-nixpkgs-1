From: "lbsekr" <lbsekr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/OCI-Containers: New option to initialise volumes
Date: Mon, 07 Apr 2025 09:42:44 +0000
Message-ID: <396677.rc2030873057@nixpkgs.nixlore.dev>
In-Reply-To: <396677.rc2030452135@nixpkgs.nixlore.dev>
References: <396677@nixpkgs.nixlore.dev> <396677.rc2030452135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396677#discussion_r2030873057
X-GitHub-Login: lbsekr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -421,6 +467,53 @@ let
> [...]
> +                import_volume = volume_name: tarballStream: ''
> +                ${cfg.backend} volume create ${escapeShellArg volume_name} && \
> +                ${tarballStream} | ${cfg.backend} run --rm -i -v ${escapeShellArg volume_name}:/bak_unpacked alpine sh -c "tar -xf - -C /bak_unpacked" \
> +                || echo "volume ${escapeShellArg volume_name} was not intialized" >&1
> +                '';
> +              };
> +              commands = if cfg.backend == "docker" then docker_commands else if cfg.backend == "podman" then podman_commands else throw "Unhandled backend: ${cfg.backend}"; 
> +              volumes = if builtins.isAttrs container.volumes then lib.filterAttrs (n: v: (isNamedVolume n) && v != null) container.volumes else {};

Done
