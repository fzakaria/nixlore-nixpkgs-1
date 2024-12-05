From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.argcomplete: add patch to fix downstream issues
Date: Thu, 05 Dec 2024 17:20:42 +0000
Message-ID: <362121.rc1871792149@nixpkgs.nixlore.dev>
In-Reply-To: <362121.patch.acb21107e5eb@nixpkgs.nixlore.dev>
References: <362121@nixpkgs.nixlore.dev> <362121.patch.acb21107e5eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362121#discussion_r1871792149
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argcomplete/default.nix b/pkgs/development/python-modules/argcomplete/default.nix
> @@ -21,6 +21,13 @@ buildPythonPackage rec {
>      hash = "sha256-um8iFzEHExTRV1BAl86/XKLc7vmf2Ws1dB83agfvoec=";
>    };
>  
> +  patches = [
> +    # fixes issues with python3Packages.traitlets tests
> +    # https://git.launchpad.net/ubuntu/+source/python-argcomplete/tree/debian/patches/python-3.13-compat.patch?h=ubuntu/plucky
> +    # https://github.com/kislyuk/argcomplete/pull/513
> +    ./python-3.13-compat.patch

Cant we use the Github patch link directly instead of reuploading it herer again?

https://github.com/kislyuk/argcomplete/commit/7438d1fa962eb736af9754669f200f29c5b6025d.patch
