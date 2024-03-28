From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft: mark broken
Date: Thu, 28 Mar 2024 06:54:25 +0000
Message-ID: <299645.rc1542401500@nixpkgs.nixlore.dev>
In-Reply-To: <299645.rc1542270112@nixpkgs.nixlore.dev>
References: <299645@nixpkgs.nixlore.dev> <299645.rc1542270112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299645#discussion_r1542401500
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/minecraft/default.nix b/pkgs/games/minecraft/default.nix
> @@ -151,6 +151,7 @@ stdenv.mkDerivation rec {
>      sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.unfree;
>      platforms = [ "x86_64-linux" ];
> +    broken = builtins.trace "Warning: minecraft-launcher will fail on NixOS for versions >1.19, try prismlauncher or atlauncher instead" false;

changed to `true`.
