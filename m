From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastcdr: fix build tests
Date: Sat, 30 Dec 2023 12:24:20 +0000
Message-ID: <277300.rc1438581407@nixpkgs.nixlore.dev>
In-Reply-To: <277300.patch.87dd96f50719@nixpkgs.nixlore.dev>
References: <277300@nixpkgs.nixlore.dev> <277300.patch.87dd96f50719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277300#discussion_r1438581407
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fastcdr/default.nix b/pkgs/development/libraries/fastcdr/default.nix
> @@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    cmakeFlags = lib.optional (stdenv.hostPlatform.isStatic) "-DBUILD_SHARED_LIBS=OFF"
> -  # fastcdr doesn't respect BUILD_TESTING
> -  ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "-DEPROSIMA_BUILD_TESTS=ON"
> +  # upstream turns BUILD_TESTING=OFF by default and doesn't honor cmake's default (=ON)
> +  ++ lib.optional (stdenv.hostPlatform == stdenv.buildPlatform) "-DBUILD_TESTING=ON"

```suggestion
  ++ lib.optional (finalAttrs.finalPackage.doCheck) "-DBUILD_TESTING=ON"
```

(note use of `finalPackage` because  I think (?) the default hostPlatform == buildPlatform filtering happens inside `mkDerivation`)
