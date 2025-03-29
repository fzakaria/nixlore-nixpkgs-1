From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xtensor: Fix darwin build with clang
Date: Sat, 29 Mar 2025 11:35:19 +0000
Message-ID: <393992.rc2019779801@nixpkgs.nixlore.dev>
In-Reply-To: <393992.patch.05d78e5d2f69@nixpkgs.nixlore.dev>
References: <393992@nixpkgs.nixlore.dev> <393992.patch.05d78e5d2f69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393992#discussion_r2019779801
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xt/xtensor/package.nix b/pkgs/by-name/xt/xtensor/package.nix
> @@ -22,6 +22,9 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-hVfdtYcJ6mzqj0AUu6QF9aVKQGYKd45RngY6UN3yOH4=";
>    };
>  
> +  # See https://github.com/xtensor-stack/xtensor/pull/2821
> +  patches = lib.optionals stdenv.cc.isClang [ ./0001-Fix-clang-build-errors-on-darwin.patch ]

```suggestion
  patches = lib.optionals stdenv.cc.isClang [ ./0001-Fix-clang-build-errors-on-darwin.patch ];
```
