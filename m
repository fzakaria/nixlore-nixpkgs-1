From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add the conda package manager
Date: Sun, 17 Mar 2024 00:23:14 +0000
Message-ID: <296461.rc1527375276@nixpkgs.nixlore.dev>
In-Reply-To: <296461.patch.9032d723d020@nixpkgs.nixlore.dev>
References: <296461@nixpkgs.nixlore.dev> <296461.patch.9032d723d020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296461#discussion_r1527375276
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmamba/package.nix b/pkgs/by-name/li/libmamba/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +, zstd
> +, bzip2
> +, python3
> +, ...
> +}:
> +let
> +  mamba-libsolv = libsolv.override { withConda = true; };
> +in

I guess this is arguable, but I'd rather add a top-level attribute for this (e.g. `libsolv-with-conda = ...` in `all-packages.nix`) and take it as is from callPackage.
