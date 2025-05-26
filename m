From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.0.30 -> 0.1.0
Date: Mon, 26 May 2025 13:59:53 +0000
Message-ID: <410674.rc2107417459@nixpkgs.nixlore.dev>
In-Reply-To: <410674.rc2106328075@nixpkgs.nixlore.dev>
References: <410674@nixpkgs.nixlore.dev> <410674.rc2106328075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410674#discussion_r2107417459
X-GitHub-Login: r-vdp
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

https://github.com/uutils/coreutils/issues/7996
