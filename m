From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.orbax-checkpoint: 0.6.4 -> 0.10.2
Date: Thu, 31 Oct 2024 00:30:12 +0000
Message-ID: <347112.rc1823627376@nixpkgs.nixlore.dev>
In-Reply-To: <347112.patch.8fcee6fad69a@nixpkgs.nixlore.dev>
References: <347112@nixpkgs.nixlore.dev> <347112.patch.8fcee6fad69a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347112#discussion_r1823627376
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/orbax-checkpoint/default.nix b/pkgs/development/python-modules/orbax-checkpoint/default.nix
> @@ -90,7 +90,7 @@ buildPythonPackage rec {
>  
>    meta = {
>      description = "Orbax provides common utility libraries for JAX users";
> -    homepage = "https://github.com/google/orbax/tree/main/checkpoint";
> +    homepage = "https://github.com/google/orbax/blob/v${version}/checkpoint/CHANGELOG.md";
>      changelog = "https://github.com/google/orbax/releases/tag/v${version}";

```suggestion
    homepage = "https://github.com/google/orbax/tree/main/checkpoint";
    changelog = "https://github.com/google/orbax/blob/${src.rev}/checkpoint/CHANGELOG.md";
```
or use `lib.removePrefix "refs/tags/" src.rev`
