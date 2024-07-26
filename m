From: "ereslibre" <ereslibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia-container-toolkit: do not shadow docker executable
Date: Fri, 26 Jul 2024 15:41:47 +0000
Message-ID: <330197.rc1693273984@nixpkgs.nixlore.dev>
In-Reply-To: <330197.rc1693267122@nixpkgs.nixlore.dev>
References: <330197@nixpkgs.nixlore.dev> <330197.rc1693267122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330197#discussion_r1693273984
X-GitHub-Login: ereslibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nv/nvidia-container-toolkit/package.nix b/pkgs/by-name/nv/nvidia-container-toolkit/package.nix
> @@ -56,6 +56,12 @@ buildGoModule rec {
> [...]
>    ];
>  
> +  subPackages = [
> +    "cmd/nvidia-ctk"
> +    "cmd/nvidia-container-runtime"
> +    "cmd/nvidia-container-runtime-hook"
> +  ];
> +

`nvidia-container-toolkit` has a lot of binaries in its tree. Some of them are under https://github.com/NVIDIA/nvidia-container-toolkit/tree/a470818ba7d9166be282cd0039dd2fc9b0a34d73/cmd. Others are under https://github.com/NVIDIA/nvidia-container-toolkit/tree/a470818ba7d9166be282cd0039dd2fc9b0a34d73/tools/container.

The last one is the one causing the shadowing for docker, but in reality the main issue is that some of those despite being named `docker` or `crio` are not meant to shadow the original binaries, but just named like that to set up the corresponding runtime configuration.

I believe we don't need to expose that kind of tooling to the user, and that NixOS will properly configure the given runtime with regular NixOS options. This is an implementation detail in my opinion.

So with `subPackages` what we are telling `buildGoModule` is: instead of building all the binaries that you can find in this tree structure, just build `cmd/nvidia-ctk`, `cmd/nvidia-container-runtime` and `cmd/nvidia-container-runtime-hook`.

To be honest, I would even just try with `cmd/nvidia-ctk` and then start adding more binaries as we see are missing, but this was a way to start.
