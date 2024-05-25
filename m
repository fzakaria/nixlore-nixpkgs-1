From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: fix build with CUDA support
Date: Sat, 25 May 2024 08:37:41 +0000
Message-ID: <314186.rc1614467526@nixpkgs.nixlore.dev>
In-Reply-To: <314186.patch.bfa1038277d0@nixpkgs.nixlore.dev>
References: <314186@nixpkgs.nixlore.dev> <314186.patch.bfa1038277d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314186#discussion_r1614467526
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nomacs/package.nix b/pkgs/by-name/no/nomacs/package.nix
> @@ -38,7 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
>      exiv2
>      libraw
>      libtiff
> -    opencv4
> +    # after figure out some python issues, swith to "dev" instead of "cxxdev"

```suggestion
    # Once python stops relying on `propagatedBuildInputs` (https://github.com/NixOS/nixpkgs/issues/272178), deprecate `cxxdev` and switch to `dev`;
    # note `dev` is selected by `mkDerivation` automatically, so one should omit `getOutput "dev"`;
```
