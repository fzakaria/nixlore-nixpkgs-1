From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux/common-config: Adjust some options unavailable on i686
Date: Sun, 23 Feb 2025 19:20:24 +0000
Message-ID: <384588.rc1966861937@nixpkgs.nixlore.dev>
In-Reply-To: <384588.patch.d0d4a8cab96e@nixpkgs.nixlore.dev>
References: <384588@nixpkgs.nixlore.dev> <384588.patch.d0d4a8cab96e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384588#discussion_r1966861937
X-GitHub-Login: timschumi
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

Wasn't sure where exactly this condition should go (in theory it's dependent on kernel version?) and whether I should be listing all architectures that have Rust disabled, so I put it here for now to get discussion started.
