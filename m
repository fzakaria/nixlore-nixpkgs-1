From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.argcomplete: add patch to fix downstream issues
Date: Thu, 05 Dec 2024 17:30:57 +0000
Message-ID: <362121.rc1871807446@nixpkgs.nixlore.dev>
In-Reply-To: <362121.rc1871792149@nixpkgs.nixlore.dev>
References: <362121@nixpkgs.nixlore.dev> <362121.rc1871792149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362121#discussion_r1871807446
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

the pr is merged upstream according github, or is the repo using some strange branching model?

edit: so actually it was squash merged to https://github.com/kislyuk/argcomplete/commit/bdf34f3d474b323457d4078b1ab49cdeccc210bb in develop
