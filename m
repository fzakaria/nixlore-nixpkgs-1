From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] home-assistant: 2024.8.1 -> 2024.8.2
Date: Fri, 16 Aug 2024 22:50:22 +0000
Message-ID: <335249.rc1720428560@nixpkgs.nixlore.dev>
In-Reply-To: <335249.patch.2321cc2ee8c0@nixpkgs.nixlore.dev>
References: <335249@nixpkgs.nixlore.dev> <335249.patch.2321cc2ee8c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335249#discussion_r1720428560
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
> @@ -25,15 +25,18 @@ buildPythonPackage rec {
> [...]
>    postPatch = ''
>      substituteInPlace systembridgeconnector/_version.py \
>        --replace-fail ", dev=0" ""
>    '';
>  
> -  build-system = [ setuptools ];
> +  build-system = [
> +    incremental

I think you'll have to patch out the pinning of incremental in `requirements_setup.txt`.
