From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] cudaPackages: enable cross-compilation (take two)
Date: Tue, 23 Jan 2024 14:35:12 +0000
Message-ID: <279952.rc1463374822@nixpkgs.nixlore.dev>
In-Reply-To: <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
References: <279952@nixpkgs.nixlore.dev> <279952.patch.0fa534c40570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1463374822
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -46,7 +46,7 @@ let
>    # redistArch :: String
>    # The redistArch is the name of the architecture for which the redistributable is built.
>    # It is `"unsupported"` if the redistributable is not supported on the target platform.
> -  redistArch = flags.getRedistArch hostPlatform.system;
> +  redistArch = flags.getRedistArch targetPlatform.system;

Why? I think we generally want the host system's binaries, except when we handle `lib/` and `nvvm/lib/` in `nvcc` (then we do want target)
