From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Enable MS-compatible secure boot with OVMF
Date: Thu, 15 Feb 2024 17:15:47 +0000
Message-ID: <284874.rc1491360439@nixpkgs.nixlore.dev>
In-Reply-To: <284874.rc1491040467@nixpkgs.nixlore.dev>
References: <284874@nixpkgs.nixlore.dev> <284874.rc1491040467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284874#discussion_r1491360439
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/OVMF/default.nix b/pkgs/applications/virtualization/OVMF/default.nix
> @@ -34,16 +49,35 @@ let
> [...]
> +
> +  buildPrefix = "Build/*/*";
> +
>  in
>  
> +assert systemManagementModeRequired -> stdenv.hostPlatform.isx86;
> +assert msVarsTemplate -> fdSize4MB;
> +# TODO: Support other platforms.

If you don't have an arm device, you can try using binfmt to virtualize the platform. https://nixos.wiki/wiki/NixOS_on_ARM#Compiling_through_binfmt_QEMU
