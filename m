From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update Nvidia/Mellanox Packages 2025-06-07
Date: Tue, 08 Jul 2025 15:32:55 +0000
Message-ID: <423129.rc2192847337@nixpkgs.nixlore.dev>
In-Reply-To: <423129.patch.405f561c3775@nixpkgs.nixlore.dev>
References: <423129@nixpkgs.nixlore.dev> <423129.patch.405f561c3775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423129#discussion_r2192847337
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/mstflint_access/default.nix b/pkgs/os-specific/linux/mstflint_access/default.nix
> @@ -29,7 +29,11 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      runHook preInstall
>  
> -    install -D ${pname}.ko $out/lib/modules/${kernel.modDirVersion}/extra/${pname}.ko
> +    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \

Can't we use `installFlags` for this?
