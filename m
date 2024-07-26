From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] corefreq: init at 1.98.4
Date: Fri, 26 Jul 2024 02:18:40 +0000
Message-ID: <330049.rc1692409623@nixpkgs.nixlore.dev>
In-Reply-To: <330049.rc1692404275@nixpkgs.nixlore.dev>
References: <330049@nixpkgs.nixlore.dev> <330049.rc1692404275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330049#discussion_r1692409623
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
> @@ -541,6 +541,8 @@ in {
>  
>      turbostat = callPackage ../os-specific/linux/turbostat { };
>  
> +    corefreq = callPackage ../os-specific/linux/corefreq { };

Is there a `by-name` pattern for kernel modules? It needs to be part of the kernelPackages scope in order to be injected the right `kernel` dependency.
