From: "sudoforge" <sudoforge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: mark broken
Date: Thu, 28 Mar 2024 03:36:35 +0000
Message-ID: <299645.rc1542270112@nixpkgs.nixlore.dev>
In-Reply-To: <299645.patch.8b34e455642c@nixpkgs.nixlore.dev>
References: <299645@nixpkgs.nixlore.dev> <299645.patch.8b34e455642c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299645#discussion_r1542270112
X-GitHub-Login: sudoforge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -151,6 +151,7 @@ stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
>      platforms = [ "x86_64-linux" ];
> +    broken = builtins.trace "Warning: minecraft-launcher will fail on NixOS for versions >1.19, try prismlauncher or atlauncher instead" false;

given that this has been [broken since June 2022](https://github.com/NixOS/nixpkgs/issues/179323), i would strongly encourage this package to be marked as broken instead of simply warning.
