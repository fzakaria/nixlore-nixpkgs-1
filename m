From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Fri, 28 Feb 2025 01:05:05 +0000
Message-ID: <384588.rc1974581841@nixpkgs.nixlore.dev>
In-Reply-To: <384588.rc1966861937@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.rc1966861937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r1974581841
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -43,7 +43,7 @@ let
>    );
>  
>    forceRust = features.rust or false;
> -  kernelSupportsRust = lib.versionAtLeast version "6.7";
> +  kernelSupportsRust = lib.versionAtLeast version "6.7" && !stdenv.hostPlatform.isi686;

I wouldn't bother with checks this precise for kernels that are EOL anyway. We should be fine with a hard cutoff at 6.12.
