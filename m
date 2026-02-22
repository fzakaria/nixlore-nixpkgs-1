From: "DaRacci" <DaRacci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Sun, 22 Feb 2026 07:35:02 +0000
Message-ID: <353890.rc2837310959@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r2837310959
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,772 @@
> [...]
> +              } \
> +              -maxParallelVacuumPerServer=${toString cfg.master.maxParallelVacuum} \
> +              ${
> +                lib.optionalString (cfg.master.peers != [ ]) "-peers=${lib.concatStringsSep "," cfg.master.peers}"
> +              } \
> +              ${lib.optionalString (
> +                cfg.master.whiteList != [ ]
> +              ) "-whiteList=${lib.concatStringsSep "," cfg.master.whiteList}"}

Since there is alot going on here for maintainability it would be ideal to switch the arguments to using `lib.cli.toCommandLine`.

This applies to the other service `ExecStart` options too
