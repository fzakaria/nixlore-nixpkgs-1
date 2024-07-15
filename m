From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: 2024.6.4 -> 2024.7.0
Date: Mon, 15 Jul 2024 23:20:50 +0000
Message-ID: <327501.rc1678497118@nixpkgs.nixlore.dev>
In-Reply-To: <327501.patch.9f460247f5ec@nixpkgs.nixlore.dev>
References: <327501@nixpkgs.nixlore.dev> <327501.patch.9f460247f5ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327501#discussion_r1678497118
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -90,7 +90,7 @@ in buildNpmPackage rec {
>      moreutils
>      napi-rs-cli
>      pkg-config
> -    python3
> +    python311

Does
```suggestion
    (python3.withPackages (ps: with ps; [ setuptools ]))
```
work with Python 3.12?
