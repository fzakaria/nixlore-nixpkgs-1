From: "ShadowApex" <ShadowApex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerstation: init at 0.4.2
Date: Sun, 29 Dec 2024 19:15:16 +0000
Message-ID: <367781.c2564816597@nixpkgs.nixlore.dev>
In-Reply-To: <367781@nixpkgs.nixlore.dev>
References: <367781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367781#issuecomment-2564816597
X-GitHub-Login: ShadowApex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> aarch64-linux failed when building ryzenadj. Ideally we would avoid the vendored ryzenadj copy:
> 
> ```diff
> diff --git a/pkgs/by-name/po/powerstation/package.nix b/pkgs/by-name/po/powerstation/package.nix
> index f24da86884f1..b0a308c90120 100644
> --- a/pkgs/by-name/po/powerstation/package.nix
> +++ b/pkgs/by-name/po/powerstation/package.nix
> @@ -5,6 +5,7 @@
>    pkg-config,
>    udev,
>    pciutils,
> +  ryzenadj,
>    cmake,
>  }:
>  
> @@ -31,8 +32,12 @@ rustPlatform.buildRustPackage rec {
>    buildInputs = [
>      udev
>      pciutils
> +    ryzenadj
>    ];
>  
> +  # use our ryzenadj library
> +  env.DOCS_RS = "1";
> +
>    postInstall = ''
>      cp -r rootfs/usr/* $out/
>    '';
> ```
> 
> But unfortunately the vendored copy is at 0.15, whilst our package is at 0.16, so it doesn't work.

I haven't done testing on ARM, so it might not be suitable for that platform, yet. Ryzenadj itself is really only useful on AMD iGPU hardware which is exclusively x86_64, so I may update PowerStation so this dependency is conditional based on the CPU architecture.
