From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrbk: Add required stream_compress packages
Date: Sat, 09 Dec 2023 12:06:52 +0000
Message-ID: <272646.rc1421409917@nixpkgs.nixlore.dev>
In-Reply-To: <272646.rc1420437488@nixpkgs.nixlore.dev>
References: <272646@nixpkgs.nixlore.dev> <272646.rc1420437488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272646#discussion_r1421409917
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/btrbk.nix b/nixos/modules/services/backup/btrbk.nix
> @@ -84,6 +87,18 @@ let
> [...]
> +    bzip2 = pkgs.bzip2;
> +    pbzip2 = pkgs.pbzip2;
> +    bzip3 = pkgs.bzip3;
> +    xz = pkgs.xz;
> +    lzo = pkgs.lzo;
> +    lz4 = pkgs.lz4;
> +    zstd = pkgs.zstd;
> +  };

this is probably good covered by the enum type of stream_compress? what do you think
```
       error: A definition for option `services.btrbk.instances.remote_myhost.settings.stream_compress' is not of type `one of "gzip", "pigz", "bzip2", "pbzip2", "bzip3", "xz", "lzo", "lz4", "zstd", "no"'. Definition values:
       - In `/home/onny/projects/nixpkgs/vm-btrbk.nix': "lz5"
 ```
