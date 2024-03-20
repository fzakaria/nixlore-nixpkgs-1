From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Wed, 20 Mar 2024 11:29:06 +0000
Message-ID: <279952.rc1531920543@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1531920543
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -195,14 +193,21 @@ backendStdenv.mkDerivation (
> [...]
>        # See its documentation in ./setup-hooks/extension.nix.
> -      autoAddCudaCompatRunpath
> +      # NOTE(@connorbaker): Because autoAddCudaCompatRunpath is in nativeBuildInputs, it tries to use toolchains
> +      # from buildPlatform, but that's not what we want. We want to use our host/target toolchains!
> +      # To overcome this, we access the `__spliced` attribute and choose the `hostTarget` attribute.
> +      # In the case the `__spliced` attribute doesn't exist, we just use the hook directly (because we're not
> +      # cross-compiling).
> +      autoAddCudaCompatRunpath.__spliced.hostTarget or autoAddCudaCompatRunpath

I was wondering if we should introduce primitives like

```
forPlatform = offsets: p: p.__spliced."pkgs${offsets}" or p;
forBuildHost = forPlatform "BuildHost";
forHostTarget = forPlatform "HostTarget";
# etc
```
