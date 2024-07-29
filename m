From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Mon, 29 Jul 2024 14:27:36 +0000
Message-ID: <328258.rc1695338939@nixpkgs.nixlore.dev>
In-Reply-To: <328258.rc1692028420@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.rc1692028420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1695338939
X-GitHub-Login: cfhammill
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

looking at this list I still don't really see what's out of place, we have
```
pname
version
src
stdenv
<env var>
postPatch
preBuild
*buildInputs
dontUseCmakeConfigure
relaxDeps
importsCheck
meta
```
is it that preBuild belongs before the (missing) buildPhase? So between dontUseCmakeConfigure and relaxDeps?
