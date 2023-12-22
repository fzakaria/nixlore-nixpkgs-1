From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages: replace the FHS paths in pkg-config files
Date: Fri, 22 Dec 2023 21:12:51 +0000
Message-ID: <275921.rc1435348918@nixpkgs.nixlore.dev>
In-Reply-To: <275921.rc1435324643@nixpkgs.nixlore.dev>
References: <275921@nixpkgs.nixlore.dev> <275921.rc1435324643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275921#discussion_r1435348918
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -63,7 +77,9 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
>      oldAttrs: {
>        propagatedBuildInputs = [final.setupCudaHook];
>  
> -      meta = (oldAttrs.meta or {}) // {
> +      allowFHSReferences = true;

It's only used to disable this: https://github.com/NixOS/nixpkgs/blob/684ca4d96e6447cf6eb0ceb23128bb975cfd7a00/pkgs/development/cuda-modules/generic-builders/manifest.nix#L226-L232

I'm not sure about documenting things we might want to delete, but I guess I should elaborate that the reason we disable the check for nvcc is that the binaries themselves (nvcc and cicc) contain matches
