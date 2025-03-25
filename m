From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs-cluster: init
Date: Tue, 25 Mar 2025 08:04:46 +0000
Message-ID: <292290.rc2011525471@nixpkgs.nixlore.dev>
In-Reply-To: <292290.patch.950324a23eaf@nixpkgs.nixlore.dev>
References: <292290@nixpkgs.nixlore.dev> <292290.patch.950324a23eaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292290#discussion_r2011525471
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs-cluster.nix b/nixos/modules/services/network-filesystems/ipfs-cluster.nix
> @@ -0,0 +1,136 @@
> [...]
> +    };
> +
> +    systemd.services.ipfs-cluster = {
> +      environment.IPFS_CLUSTER_PATH = cfg.dataDir;
> +      wantedBy = [ "multi-user.target" ];
> +
> +      wants = [ "ipfs-cluster-init.service" ];
> +      after = [ "ipfs-cluster-init.service" ];

I take it this works with the condition on `ipfs-cluster-init`? Since it won't run once the data directory is initialized.
