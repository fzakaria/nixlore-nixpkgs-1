From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: drop slirp4netns which has been replaced by passt
Date: Sun, 30 Jun 2024 09:09:22 +0000
Message-ID: <313670.rc1660108256@nixpkgs.nixlore.dev>
In-Reply-To: <313670.patch.56e8106538ca@nixpkgs.nixlore.dev>
References: <313670@nixpkgs.nixlore.dev> <313670.patch.56e8106538ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313670#discussion_r1660108256
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman/default.nix b/nixos/modules/virtualisation/podman/default.nix
> @@ -5,12 +5,15 @@ let
> [...]
> -  podmanPackage = (pkgs.podman.override {
> +  podmanPackage = pkgs.podman.override {
>      extraPackages = cfg.extraPackages
>        # setuid shadow
>        ++ [ "/run/wrappers" ]
>        ++ lib.optional (config.boot.supportedFilesystems.zfs or false) config.boot.zfs.package;
> -  });
> +    extraRuntimes = lib.optionals (config.virtualisation.containers.containersConf.settings.network.default_rootless_network_cmd or "" == "slirp4netns") (with pkgs; [

```suggestion
    extraRuntimes = cfg.extraRuntimes 
      ++ lib.optionals (config.virtualisation.containers.containersConf.settings.network.default_rootless_network_cmd or "" == "slirp4netns") (with pkgs; [
```

Would be correct then to keep any existing extraRuntimes?
