From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stp: 2.3.3 -> 2.3.4; fix tests; fix aarch64 compatibility; fix Python bindings; fix Darwin compatibility
Date: Mon, 18 Nov 2024 08:12:35 +0000
Message-ID: <348447.rc1846056101@nixpkgs.nixlore.dev>
In-Reply-To: <348447.patch.8f31d5335e3a@nixpkgs.nixlore.dev>
References: <348447@nixpkgs.nixlore.dev> <348447.patch.8f31d5335e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348447#discussion_r1846056101
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stp/package.nix b/pkgs/by-name/st/stp/package.nix
> @@ -35,36 +44,111 @@ stdenv.mkDerivation rec {
> [...]
> -      $cmakeFlagsArray
> -      "-DBUILD_SHARED_LIBS=ON"
> -      "-DPYTHON_LIB_INSTALL_DIR=$python_install_dir"
> -    )
> +
> +  cmakeFlags =
> +    let
> +      onOff = var: flag: lib.singleton "-D${var}=${if flag then "ON" else "OFF"}";

Please use `lib.cmakeBool`
