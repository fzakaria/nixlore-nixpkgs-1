From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.bitsandbytes: 0.43.1 -> 0.43.3
Date: Tue, 29 Oct 2024 20:46:46 +0000
Message-ID: <343246.rc1821511056@nixpkgs.nixlore.dev>
In-Reply-To: <343246.rc1821430548@nixpkgs.nixlore.dev>
References: <343246@nixpkgs.nixlore.dev> <343246.rc1821430548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343246#discussion_r1821511056
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bitsandbytes/default.nix b/pkgs/development/python-modules/bitsandbytes/default.nix
> @@ -1,39 +1,44 @@
> [...]
> +    (lib.getDev libcublas) # cublas_v2.h
> +    (lib.getLib libcublas)
>      libcurand
>      libcusolver # cusolverDn.h
> -    libcusparse # cusparse.h
> +    (lib.getDev libcusparse) # cusparse.h
> +    (lib.getLib libcusparse)
> +    libcusparse.lib

It works with `lib.getDev libcusparse` alone.
