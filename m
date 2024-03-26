From: "Mintsuki" <Mintsuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] limine: init at 7.3.0
Date: Tue, 26 Mar 2024 17:58:17 +0000
Message-ID: <298048.rc1539838283@nixpkgs.nixlore.dev>
In-Reply-To: <298048.rc1535693586@nixpkgs.nixlore.dev>
References: <298048@nixpkgs.nixlore.dev> <298048.rc1535693586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298048#discussion_r1539838283
X-GitHub-Login: Mintsuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/limine/package.nix b/pkgs/by-name/li/limine/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +{
> +  # Helpers
> +  fetchurl
> +, lib
> +, stdenvNoCC
> +, # Dependencies
> +  llvmPackages

I would suggest using `stdenv` as normal to build the `limine` executable with the default `cc`. This does not affect the compiler used to compile the actual bootloader, which is controlled by `CC_FOR_TARGET` and will default on `clang` if present.
