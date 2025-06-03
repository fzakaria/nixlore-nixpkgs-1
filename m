From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 21:06:27 +0000
Message-ID: <406740.rc2124930911@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2124930911
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/lib/versions.nix b/pkgs/development/cuda-modules/_cuda/lib/versions.nix
> @@ -69,11 +66,59 @@ in
> [...]
> +  matchQuantized =
> +    v1: v2:
> +    let
> +      components1 = lib.length (lib.versions.splitVersion v1);
> +      components2 = lib.length (lib.versions.splitVersion v2);
> +      components = lib.min components1 components2;
> +    in
> +    quantizeVersion components v1 == quantizeVersion components v2;

```suggestion
    let
      components1 = lib.versions.splitVersion v1;
      components2 = lib.versions.splitVersion v2;
      minNumComponents = lib.min (lib.length components1) (lib.length components2);
    in
    lib.take minNumComponents components1 == lib.take minNumComponents components2;
```

Wasteful to re-split the string.
