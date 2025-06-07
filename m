From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: move to by-name and clean up
Date: Sat, 07 Jun 2025 13:35:49 +0000
Message-ID: <414670.rc2133837787@nixpkgs.nixlore.dev>
In-Reply-To: <414670.patch.c47a37d00bfc@nixpkgs.nixlore.dev>
References: <414670@nixpkgs.nixlore.dev> <414670.patch.c47a37d00bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414670#discussion_r2133837787
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediaelch/package.nix b/pkgs/by-name/me/mediaelch/package.nix
> @@ -47,36 +52,31 @@ stdenv.mkDerivation rec {
> [...]
> -  ];
> -
>    cmakeFlags = [
> -    "-DDISABLE_UPDATER=ON"
> -    "-DUSE_EXTERN_QUAZIP=ON"
> -    "-DMEDIAELCH_FORCE_QT${qtVersion}=ON"
> +    (lib.cmakeBool "DISABLE_UPDATER" true)
> +    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.doCheck or false)

```suggestion
    (lib.cmakeBool "ENABLE_TESTS" finalAttrs.finalPackage.doCheck)
```
