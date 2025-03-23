From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows/build-nixos-manual: run on aarch64-linux too and upload the result
Date: Sun, 23 Mar 2025 12:24:31 +0000
Message-ID: <391928.rc2009100478@nixpkgs.nixlore.dev>
In-Reply-To: <391928.patch.0c2d6b0b38a9@nixpkgs.nixlore.dev>
References: <391928@nixpkgs.nixlore.dev> <391928.patch.0c2d6b0b38a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391928#discussion_r2009100478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/manual-nixos-v2.yml b/.github/workflows/manual-nixos-v2.yml
> @@ -34,7 +34,17 @@ jobs:
> [...]
> +          authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"
>  
>        - name: Building NixOS manual
> -        run: NIX_PATH=nixpkgs=$(pwd) nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux
> +        run: |
> +          export NIX_PATH=nixpkgs=$(pwd)
> +          nix-build --option restrict-eval true nixos/release.nix -A manual.x86_64-linux -o result-x86_64-linux
> +          nix-build --option restrict-eval true nixos/release.nix -A manual.aarch64-linux -o result-aarch64-linux

That still seems to be problematic:

https://github.com/NixOS/nixpkgs/actions/runs/14018879798/job/39248127908?pr=392354

```
error: a 'aarch64-linux' with features {} is required to build '/nix/store/nf4b0xig2znb6bx1sgg22c5gjvz4fcrf-lazy-options.json.drv', but I am a 'x86_64-linux' with features {benchmark, big-parallel, kvm, nixos-test, uid-range}
```

That's odd, because it passed in my test:

https://github.com/wolfgangwalther/nixpkgs/actions/runs/14018742162/job/39247809437?pr=632

.. ah it only pulled from cache there.

So do we really need to build the manual for aarch64 **on** aarch64? Seems like it.
