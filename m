From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Kernel updates for 2024-09-30
Date: Mon, 30 Sep 2024 16:04:18 +0000
Message-ID: <345534.rc1781401462@nixpkgs.nixlore.dev>
In-Reply-To: <345534.rc1781392312@nixpkgs.nixlore.dev>
References: <345534@nixpkgs.nixlore.dev> <345534.rc1781392312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345534#discussion_r1781401462
X-GitHub-Login: Ma27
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

OK won't block on that since it was the case already. Would file a follow-up later (or tomorrow).
