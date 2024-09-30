From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2024-09-30
Date: Mon, 30 Sep 2024 15:59:55 +0000
Message-ID: <345534.rc1781393860@nixpkgs.nixlore.dev>
In-Reply-To: <345534.rc1781392312@nixpkgs.nixlore.dev>
References: <345534@nixpkgs.nixlore.dev> <345534.rc1781392312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345534#discussion_r1781393860
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
> @@ -29,6 +29,13 @@ let
> [...]
>            (stdenv.hostPlatform.isMips && stdenv.hostPlatform.is64bit));
>  
> +  forceRust = features.rust or false;
> +  kernelSupportsRust = lib.versionAtLeast version "6.7";
> +
> +  # Currently not enabling Rust by default, as upstream requires rustc 1.81
> +  defaultRust = false;
> +  withRust = (forceRust || defaultRust) && kernelSupportsRust;

It's not, but maybe we should, yeah.
