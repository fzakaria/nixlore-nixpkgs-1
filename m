From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] isabelle: 2023 -> 2024
Date: Sat, 06 Jul 2024 17:23:41 +0000
Message-ID: <314295.rc1667396456@nixpkgs.nixlore.dev>
In-Reply-To: <314295.patch.ed0f599b4fd0@nixpkgs.nixlore.dev>
References: <314295@nixpkgs.nixlore.dev> <314295.patch.ed0f599b4fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314295#discussion_r1667396456
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isabelle/package.nix b/pkgs/by-name/is/isabelle/package.nix
> @@ -130,31 +131,29 @@ in stdenv.mkDerivation (finalAttrs: rec {
> [...]
> -      --replace 'ISABELLE_APPLE_PLATFORM64=arm64-darwin' ""
> +      --replace-fail 'ISABELLE_APPLE_PLATFORM64=arm64-darwin' ""
>    '' + lib.optionalString stdenv.isLinux ''
> -    arch=${if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64-linux"
> -           else if stdenv.hostPlatform.isx86 then "x86-linux"
> -           else "arm64-linux"}
> -    for f in contrib/*/$arch/{z3,epclextract,nunchaku,SPASS,zipperposition}; do
> +    arch=${if stdenv.hostPlatform.system == "x86_64-linux" then "x86_64-linux" else "arm64-linux"}

```suggestion
    arch=${if stdenv.hostPlatform.system == "aarch64-linux" then "arm64-linux" else stdenv.hostPlatform.system}
```
