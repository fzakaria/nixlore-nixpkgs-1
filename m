From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblake3: build as dynamic library if hostPlatform is not static
Date: Tue, 18 Feb 2025 13:10:08 +0000
Message-ID: <383091.rc1959718188@nixpkgs.nixlore.dev>
In-Reply-To: <383091.patch.e2a363a3e433@nixpkgs.nixlore.dev>
References: <383091@nixpkgs.nixlore.dev> <383091.patch.e2a363a3e433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383091#discussion_r1959718188
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libblake3/package.nix b/pkgs/by-name/li/libblake3/package.nix
> @@ -22,6 +22,8 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake
>    ];
>  
> +  cmakeFlags = lib.optional (!stdenv.hostPlatform.isStatic) "-DBUILD_SHARED_LIBS=ON";

We could set the option on static builds as well, so we don't depend on the default:

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
  ];
```
