From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Mon, 26 May 2025 14:38:21 +0000
Message-ID: <410674.rc2107480169@nixpkgs.nixlore.dev>
In-Reply-To: <410674.rc2106328075@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev> <410674.rc2106328075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#discussion_r2107480169
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
> @@ -39,11 +47,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  env = {
> +    SELINUX_INCLUDE_DIR = ''${libselinux.dev}/include'';
> +    SELINUX_LIB_DIR = lib.makeLibraryPath [
> +      libselinux
> +    ];
> +    SELINUX_STATIC = "0";
> +  };
> +

Thanks @r-vdp !
