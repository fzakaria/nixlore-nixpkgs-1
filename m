From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libogg: build shared library
Date: Fri, 18 Oct 2024 11:02:56 +0000
Message-ID: <349503.rc1806317471@nixpkgs.nixlore.dev>
In-Reply-To: <349503.patch.3841fc7d5106@nixpkgs.nixlore.dev>
References: <349503@nixpkgs.nixlore.dev> <349503.patch.3841fc7d5106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349503#discussion_r1806317471
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libogg/default.nix b/pkgs/development/libraries/libogg/default.nix
> @@ -28,6 +28,10 @@ stdenv.mkDerivation (finalAttrs: {
>      cmake
>    ];
>  
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" true)

```suggestion
    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
```
