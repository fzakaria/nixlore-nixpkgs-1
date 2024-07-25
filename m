From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 25 Jul 2024 20:03:34 +0000
Message-ID: <328258.rc1692051452@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1692028420@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1692028420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1692051452
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -123,29 +131,38 @@ buildPythonPackage rec {
> [...]
>      ++ lib.optionals cudaSupport [
> -      pynvml
>        cupy
> +      pynvml
>      ];
>  
> -  stdenv = if cudaSupport then cudaPackages.backendStdenv else stdenv_pkg;
> +  dontUseCmakeConfigure = true;

I think we oscillate somewhere around

```
pname
version
pyproject
disabled
src
patches
postPatch
[native]BuildInputs
dontUseCmakeConfigure
configurePhase
buildPhase
checkPhase
installPhase
postInstallPhase # the real install phase in case of python
```
