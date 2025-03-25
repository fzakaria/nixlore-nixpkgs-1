From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs-cluster: init
Date: Tue, 25 Mar 2025 07:59:07 +0000
Message-ID: <292290.rc2011517278@nixpkgs.nixlore.dev>
In-Reply-To: <292290.patch.950324a23eaf@nixpkgs.nixlore.dev>
References: <292290@nixpkgs.nixlore.dev> <292290.patch.950324a23eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292290#discussion_r2011517278
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,136 @@
> [...]
> +        pkgs.ipfs-cluster
> +      ];
> +      environment.IPFS_CLUSTER_PATH = cfg.dataDir;
> +      wantedBy = [ "default.target" ];
> +
> +      serviceConfig = {
> +        ExecStart = [
> +          "${pkgs.ipfs-cluster}/bin/ipfs-cluster-service init --consensus ${cfg.consensus} ${initFlags}"

```suggestion
          "${lib.getExe' pkgs.ipfs-cluster "ipfs-cluster-service"} init --consensus ${cfg.consensus} ${initFlags}"
```
