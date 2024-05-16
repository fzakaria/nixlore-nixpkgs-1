From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic: Pass hostPlatform.gcc attribute
Date: Thu, 16 May 2024 11:50:51 +0000
Message-ID: <283460.rc1603199835@nixpkgs.nixlore.dev>
In-Reply-To: <283460.rc1467698839@nixpkgs.nixlore.dev>
References: <283460@nixpkgs.nixlore.dev> <283460.rc1467698839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283460#discussion_r1603199835
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -272,8 +272,10 @@ let
>            if stdenv.isLinux
>            then makeMuslParsedPlatform stdenv.hostPlatform.parsed
>            else stdenv.hostPlatform.parsed;
> -      } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
> -        gcc.abi = "elfv2";
> +        gcc = (lib.optionalAttrs (stdenv.hostPlatform ? gcc) stdenv.hostPlatform.gcc) //
> +          lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
> +            abi = "elfv2";

Yes, this version looks right to me.

You could simplify to

```nix
gcc = lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") { abi = "elfv2"; } //
  stdenv.hostPlatform.gcc or {};
```
