From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Fri, 22 Nov 2024 12:38:22 +0000
Message-ID: <357113.rc1853852438@nixpkgs.nixlore.dev>
In-Reply-To: <357113.rc1853091532@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev> <357113.rc1853091532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#discussion_r1853852438
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
> @@ -1,19 +1,18 @@
> [...]
> -  python3Packages,
>    rustPlatform,
>    versionCheckHook,
>    nix-update-script,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +stdenv.mkDerivation rec {

Ok, this is a fair take. However, this should be discussed in a more general way then. If you feel that using `mkDerivation` for everything (or as most as possible), then you should make a case for it on discourse or in an RFC I guess.
Well, for the packages that you are the maintainer of, I guess that you could do however you want (as long as it satisfies the standard of nixpkgs).
But in general, I think that using the "standards"/"conventions" helps the nixpkgs code-base to remain consistent and not to turn into a zoo of personal preferences.
Also, "you not understanding a hook" is not a reason not to understand it and use it if appropriate.

I might sound harsh and this is not my objective at all. I just wanted to understand better your argument.
It could be completely legit to argue for using `mkDerivation` over `buildRustPackage` in some cases, but here, I was not able to see the benefits.

Best :)
