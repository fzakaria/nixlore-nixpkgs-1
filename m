From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] test-drive: 0.4.0 -> 0.5.0
Date: Mon, 09 Sep 2024 16:41:58 +0000
Message-ID: <340796.rc1750585382@nixpkgs.nixlore.dev>
In-Reply-To: <340796.patch.e295c34808e9@nixpkgs.nixlore.dev>
References: <340796@nixpkgs.nixlore.dev> <340796.patch.e295c34808e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340796#discussion_r1750585382
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/test-drive/default.nix b/pkgs/development/libraries/test-drive/default.nix
> @@ -19,6 +19,12 @@ stdenv.mkDerivation rec {
>      mesonEmulatorHook
>    ];
>  
> +  # Extended double and quadruple precision on AArch64 causes compilation issues
> +  # https://github.com/fortran-lang/test-drive/issues/44
> +  mesonFlags = lib.optionals stdenv.hostPlatform.isAarch64 [
> +    "-Dxdp=disabled"

```suggestion
    (lib.mesonEnable "xdp" false)
```
