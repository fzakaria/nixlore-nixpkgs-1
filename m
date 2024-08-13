From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 13 Aug 2024 22:33:48 +0000
Message-ID: <332752.rc1716025131@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.0505523e987e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1716025131
X-GitHub-Login: philiptaron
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

Curious: why do you prefer `nativeBuildInputs` above string interpolation?
