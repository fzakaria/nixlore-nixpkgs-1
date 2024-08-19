From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Mon, 19 Aug 2024 11:06:11 +0000
Message-ID: <332752.rc1721618888@nixpkgs.nixlore.dev>
In-Reply-To: <332752.rc1716025131@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.rc1716025131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1721618888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/default.nix b/pkgs/build-support/compress-drv/default.nix
> @@ -70,9 +70,9 @@ let
>      '';
>    formatsPipe = builtins.concatStringsSep "|" formats;
>  in
> -runCommand "${drv.name}-compressed" { } ''
> +runCommand "${drv.name}-compressed" { nativeBuildInputs = [ xorg.lndir ]; } ''

It is cross friendlier and the script is shorter.
