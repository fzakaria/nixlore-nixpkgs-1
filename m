From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: drop slirp4netns which has been replaced by passt
Date: Fri, 21 Jun 2024 16:43:13 +0000
Message-ID: <313670.rc1649202324@nixpkgs.nixlore.dev>
In-Reply-To: <313670.patch.56e8106538ca@nixpkgs.nixlore.dev>
References: <313670@nixpkgs.nixlore.dev> <313670.patch.56e8106538ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313670#discussion_r1649202324
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -5,12 +5,15 @@ let
> [...]
> +  podmanPackage = pkgs.podman.override {
>      extraPackages = cfg.extraPackages
>        # setuid shadow
>        ++ [ "/run/wrappers" ]
>        ++ lib.optional (config.boot.supportedFilesystems.zfs or false) config.boot.zfs.package;
> -  });
> +    extraRuntimes = lib.optionals (config.virtualisation.containers.containersConf.settings.network.default_rootless_network_cmd or "" == "slirp4netns") (with pkgs; [
> +      slirp4netns

Will this replace `runc`?
