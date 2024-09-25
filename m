From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nfsd: settings for /etc/nfs.conf
Date: Wed, 25 Sep 2024 17:30:16 +0000
Message-ID: <298068.rc1775667081@nixpkgs.nixlore.dev>
In-Reply-To: <298068.patch.ee2b899ff708@nixpkgs.nixlore.dev>
References: <298068@nixpkgs.nixlore.dev> <298068.patch.ee2b899ff708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298068#discussion_r1775667081
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/nfs.nix b/nixos/modules/tasks/filesystems/nfs.nix
> @@ -13,7 +13,46 @@ let
> [...]
> -  nfsConfFile = pkgs.writeText "nfs.conf" cfg.extraConfig;
> +
> +  # merge parameters from services.nfs.server
> +  nfsConfSettings =
> +    optionalAttrs (cfg.server.nproc != null) {
> +      nfsd.threads = cfg.server.nproc;
> +    } // optionalAttrs (cfg.server.hostName != null) {
> +      nfsd.host= cfg.hostName;

https://github.com/NixOS/nixpkgs/pull/342200
