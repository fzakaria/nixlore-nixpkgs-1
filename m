From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `qemu-utils`: reduce build closure size
Date: Sat, 21 Oct 2023 19:46:30 +0000
Message-ID: <262579.rc1367789265@nixpkgs.nixlore.dev>
In-Reply-To: <262579.patch.0dd2112aa6fa@nixpkgs.nixlore.dev>
References: <262579@nixpkgs.nixlore.dev> <262579.patch.0dd2112aa6fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262579#discussion_r1367789265
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34933,7 +34933,12 @@ with pkgs;
>      inherit (darwin) sigtool;
>    };
>  
> -  qemu-utils = callPackage ../applications/virtualization/qemu/utils.nix { };
> +  qemu-utils = callPackage ../applications/virtualization/qemu/utils.nix {
> +    qemu = qemu.override (o: {
> +      toolsOnly = true;
> +      hostCpuTargets = [ ];

Shouldn't this be implied by `toolsOnly`?
