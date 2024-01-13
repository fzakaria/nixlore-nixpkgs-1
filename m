From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stm32cubemx: wrap with FHSEnv
Date: Sat, 13 Jan 2024 23:10:56 +0000
Message-ID: <280833.rc1451619086@nixpkgs.nixlore.dev>
In-Reply-To: <280833.patch.2769038b99d9@nixpkgs.nixlore.dev>
References: <280833@nixpkgs.nixlore.dev> <280833.patch.2769038b99d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280833#discussion_r1451619086
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/stm32/stm32cubemx/default.nix b/pkgs/development/embedded/stm32/stm32cubemx/default.nix
> @@ -1,84 +1,115 @@
> [...]
>  
>  let
>    iconame = "STM32CubeMX";
> -in
> -stdenv.mkDerivation rec {
> -  pname = "stm32cubemx";
> -  version = "6.10.0";
> +  pkg = stdenvNoCC.mkDerivation rec {

Cryptic abbreviated names are for 80-era C programmers.

Also, it is easy to insert or remove a single `s`.

```suggestion
  package = stdenvNoCC.mkDerivation rec {
```
