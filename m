From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Tue, 23 Jul 2024 19:06:19 +0000
Message-ID: <328258.rc1688567315@nixpkgs.nixlore.dev>
In-Reply-To: <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev> <328258.patch.17a50f14daaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#discussion_r1688567315
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
> @@ -90,32 +92,31 @@ buildPythonPackage rec {
> [...]
>      '';
>  
>    nativeBuildInputs = [
>      cmake
>      ninja
>      packaging
> -    pythonRelaxDepsHook
> +    pythonRelaxDepsHook # not sure why this is needed, but it is

```suggestion
pythonRelaxDepsHook # `pythonRelaxDeps = true` doesn't work otherwise
```
