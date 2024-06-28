From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: drop slirp4netns which has been replaced by passt
Date: Fri, 28 Jun 2024 23:27:37 +0000
Message-ID: <313670.rc1659404369@nixpkgs.nixlore.dev>
In-Reply-To: <313670.rc1649202324@nixpkgs.nixlore.dev>
References: <313670@nixpkgs.nixlore.dev> <313670.rc1649202324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313670#discussion_r1659404369
X-GitHub-Login: SebTM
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

I wouldn't expect it to as runc is:
`runc is a CLI tool for spawning and running containers on Linux according to the OCI specification.`

and slirp4netns/passt different user-mode networking for unprivileged network namespaces. I don't see a direct connection between this change and `runc` but maybe I'm misunderstanding something?
