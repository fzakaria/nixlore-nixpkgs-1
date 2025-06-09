From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.django_5_{1,2}: don't depend on pywatchman
Date: Mon, 09 Jun 2025 20:26:38 +0000
Message-ID: <415400.rc2136450332@nixpkgs.nixlore.dev>
In-Reply-To: <415400.patch.2a3d6aec4498@nixpkgs.nixlore.dev>
References: <415400@nixpkgs.nixlore.dev> <415400.patch.2a3d6aec4498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415400#discussion_r2136450332
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django/5_2.nix b/pkgs/development/python-modules/django/5_2.nix
> @@ -110,10 +109,7 @@ buildPythonPackage rec {
>      tzdata
>    ] ++ lib.flatten (lib.attrValues optional-dependencies);
>  
> -  doCheck =
> -    !stdenv.hostPlatform.isDarwin
> -    # pywatchman depends on folly which does not support 32bits
> -    && !stdenv.hostPlatform.is32bit;
> +  doCheck = !stdenv.hostPlatform.isDarwin;

https://github.com/NixOS/nixpkgs/commit/c92582fcbba8a1806e01e2f311f514936a8b088a
