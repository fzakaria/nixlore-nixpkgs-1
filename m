From: "pedorich-n" <pedorich-n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: 1.45.4 -> 1.46.1
Date: Sat, 22 Jun 2024 02:17:49 +0000
Message-ID: <321644.rc1649531424@nixpkgs.nixlore.dev>
In-Reply-To: <321644.patch.cba1e458a849@nixpkgs.nixlore.dev>
References: <321644@nixpkgs.nixlore.dev> <321644.patch.cba1e458a849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321644#discussion_r1649531424
X-GitHub-Login: pedorich-n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
> @@ -247,7 +247,9 @@ in {
>          ++ lib.optional cfg.python.enable (pkgs.python3.withPackages cfg.python.extraPackages)
>          ++ lib.optional config.virtualisation.libvirtd.enable config.virtualisation.libvirtd.package
>          ++ lib.optional config.virtualisation.docker.enable config.virtualisation.docker.package
> -        ++ lib.optionals config.virtualisation.podman.enable [ pkgs.jq config.virtualisation.podman.package ];
> +        ++ lib.optionals config.virtualisation.podman.enable [ pkgs.jq config.virtualisation.podman.package ]
> +        # Collector's `binary_path` config option has to be set to `zpool` for this to work.

Default `binary_path` is [`/usr/bin/zpool`](https://github.com/netdata/netdata/blob/ce8b97706133fa2b4debffaf3d04d66d9b9024b3/src/go/collectors/go.d.plugin/modules/zfspool/zfspool.go#L31)
