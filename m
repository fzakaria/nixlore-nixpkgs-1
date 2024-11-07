From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/seaweedfs: init
Date: Thu, 07 Nov 2024 10:31:36 +0000
Message-ID: <353890.rc1832440877@nixpkgs.nixlore.dev>
In-Reply-To: <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
References: <353890@nixpkgs.nixlore.dev> <353890.patch.e8492bacc2a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353890#discussion_r1832440877
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/seaweedfs.nix b/nixos/modules/services/network-filesystems/seaweedfs.nix
> @@ -0,0 +1,597 @@
> [...]
> +            chown -R seaweedfs:seaweedfs ${baseDir}/.seaweedfs
> +          ''}
> +
> +          ${lib.optionalString cfg.filer.webdav.enable ''
> +            mkdir -p ${cfg.filer.webdav.cacheDir}
> +            chown -R seaweedfs:seaweedfs ${cfg.filer.webdav.cacheDir}
> +            chmod -R 755 ${cfg.filer.webdav.cacheDir}
> +          ''}

This should all be done in tmpfiles.
