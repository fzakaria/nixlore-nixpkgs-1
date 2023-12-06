From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Wed, 06 Dec 2023 15:53:45 +0000
Message-ID: <268618.rc1417574495@nixpkgs.nixlore.dev>
In-Reply-To: <268618.patch.a541b15ffe27@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev> <268618.patch.a541b15ffe27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#discussion_r1417574495
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix b/pkgs/os-specific/linux/firmware/ipu6-camera-bins/default.nix
> @@ -40,13 +33,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>      runHook postInstall
>    '';
>  
>    postFixup = ''
> -    for pcfile in $out/lib/pkgconfig/*.pc; do
> +    for pcfile in $out/lib/*/pkgconfig/*.pc; do
>        substituteInPlace $pcfile \

The only replace needed here is `prefix=/usr' "prefix=$out`, everything else is already correct upstream.
