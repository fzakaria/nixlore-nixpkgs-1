From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [staging] {nixos/}systemd: enable BTF; enable {nsresourced,mountfsd}
Date: Sun, 25 May 2025 12:04:08 +0000
Message-ID: <404864.rc2106180242@nixpkgs.nixlore.dev>
In-Reply-To: <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
References: <404864@nixpkgs.nixlore.dev> <404864.patch.2944a5b2ae12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404864#discussion_r2106180242
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11132,7 +11132,12 @@ with pkgs;
>  
>    linuxKernel = recurseIntoAttrs (callPackage ./linux-kernels.nix { });
>  
> -  inherit (linuxKernel) buildLinux linuxConfig kernelPatches;
> +  inherit (linuxKernel)
> +    buildLinux
> +    linuxConfig
> +    mergeConfigs

I think `mergeConfigs` is too generic as a top-level name.
