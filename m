From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gcc: gcc13 -> gcc14 (again)
Date: Sun, 17 Nov 2024 21:57:18 +0000
Message-ID: <356812.rc1845662554@nixpkgs.nixlore.dev>
In-Reply-To: <356812.patch.0d933223a8b6@nixpkgs.nixlore.dev>
References: <356812@nixpkgs.nixlore.dev> <356812.patch.0d933223a8b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356812#discussion_r1845662554
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/patches/default.nix b/pkgs/development/compilers/gcc/patches/default.nix
> @@ -138,13 +138,23 @@ in
> [...]
> -    name = "gcc-14-darwin-aarch64-support.patch";
> -    url = "https://github.com/iains/gcc-14-branch/compare/04696df09633baf97cdbbdd6e9929b9d472161d3..gcc-14.2-darwin-r0.diff";
> -    hash = "sha256-GEUz7KdGzd2WJ0gjX3Uddq2y9bWKdZpT3E9uZ09qLs4=";
> -  }) ];
> +  "14" = [
> +    (fetchpatch {
> +      name = "gcc-14-darwin-aarch64-support.patch";
> +      url = "https://raw.githubusercontent.com/Homebrew/formula-patches/refs/heads/master/gcc/gcc-14.2.0-r2.diff";

```suggestion
      url = "https://raw.githubusercontent.com/Homebrew/formula-patches/41fdb9d5ec21fc8165cd4bee89bd23d0c90572ee/gcc/gcc-14.2.0-r2.diff";
```
