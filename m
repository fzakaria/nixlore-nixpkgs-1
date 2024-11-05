From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Tue, 05 Nov 2024 20:16:17 +0000
Message-ID: <353890.rc1829948722@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r1829948722
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,257 @@
> [...]
> +
> +      systemd.tmpfiles.rules = [
> +        "d /var/lib/seaweedfs 0755 seaweedfs seaweedfs -"
> +        "d /var/lib/seaweedfs 0755 seaweedfs seaweedfs -"
> +        "d /var/lib/seaweedfs/master 0755 seaweedfs seaweedfs -"
> +        "d /var/lib/seaweedfs/volume 0755 seaweedfs seaweedfs -"
> +        "d /var/lib/seaweedfs/filer 0755 seaweedfs seaweedfs -"
> +      ];

This won't work if someone customizes `dataDir`. You need to use `cfg` variable.
