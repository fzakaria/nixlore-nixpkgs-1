From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: unstable-2022-01-11 -> 1.12.1
Date: Wed, 22 Jan 2025 12:39:11 +0000
Message-ID: <375773.rc1925252383@nixpkgs.nixlore.dev>
In-Reply-To: <375773.patch.29a144076ebf@nixpkgs.nixlore.dev>
References: <375773@nixpkgs.nixlore.dev> <375773.patch.29a144076ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375773#discussion_r1925252383
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
> @@ -7,11 +7,10 @@
> [...]
>    fftwSinglePrec,
>    hdf5,
> -  ilmbase,
>    libjpeg,
>    libpng,
>    libtiff,
> -  openexr,
> +  openexr_3,

```suggestion
  openexr,
```
If I understand the README of the Name-Based Package Directory correctly, we should specify dependency versions in `all_packages.nix` instead of hard-coding it in the override interface.

https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#changing-implicit-attribute-defaults

Update: This package is not inside `pkgs/by-name`, but avoiding hard-coding in the `<pkg>.override` interface is still a good idea.
