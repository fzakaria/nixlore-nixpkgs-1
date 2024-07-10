From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.llvm: add setuptools
Date: Wed, 10 Jul 2024 12:17:52 +0000
Message-ID: <325909.rc1672162023@nixpkgs.nixlore.dev>
In-Reply-To: <325909.patch.af59eb84ca37@nixpkgs.nixlore.dev>
References: <325909@nixpkgs.nixlore.dev> <325909.patch.af59eb84ca37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325909#discussion_r1672162023
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/llvm/base.nix b/pkgs/development/rocm-modules/6/llvm/base.nix
> @@ -86,7 +86,7 @@ in stdenv.mkDerivation (finalAttrs: {
>      cmake
>      ninja
>      git
> -    python3Packages.python
> +    (python3Packages.python.withPackages (p: [ p.setuptools ]))

Have you tried this?

```suggestion
    python3Packages.python
    python3Packages.setuptools
```

I ask because `recommonmark` is included in a similar fashion, and it seems to work for that package.
