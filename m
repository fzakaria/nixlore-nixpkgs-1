From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Thu, 07 Nov 2024 10:30:54 +0000
Message-ID: <353890.rc1832439911@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r1832439911
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,597 @@
> [...]
> +                  cfg.filer.webdav.enable && cfg.filer.webdav.disk != ""
> +                ) "-webdav.disk=${cfg.filer.webdav.disk}"
> +              } \
> +              ${
> +                lib.optionalString (
> +                  cfg.filer.webdav.enable && cfg.filer.webdav.replication != ""
> +                ) "-webdav.replication=${cfg.filer.webdav.replication}"
> +              }

Please group the webdav.enable condition one level higher to reduce repetition.
