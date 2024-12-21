From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pytorch-lightning: 2.4.0 -> 2.5.0
Date: Sat, 21 Dec 2024 09:28:49 +0000
Message-ID: <366841.rc1894591480@nixpkgs.nixlore.dev>
In-Reply-To: <366841.rc1894518655@nixpkgs.nixlore.dev>
References: <366841@nixpkgs.nixlore.dev> <366841.rc1894518655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366841#discussion_r1894591480
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/finetuning-scheduler/default.nix b/pkgs/development/python-modules/finetuning-scheduler/default.nix
> @@ -54,10 +56,12 @@ buildPythonPackage rec {
> [...]
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers; [ bcdarwin ];
> -    # "No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package" at import time:
> -    broken = stdenv.hostPlatform.isDarwin;
> +    badPlatforms = [
> +      # "No module named 'torch._C._distributed_c10d'; 'torch._C' is not a package" at import time:
> +      lib.systems.inspect.patterns.isDarwin
> +    ];

It gives a clearer error message and is preferred for this use case:
https://nixos.org/manual/nixpkgs/unstable/#var-meta-badPlatforms
