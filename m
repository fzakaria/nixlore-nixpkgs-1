From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add darwin support
Date: Sat, 13 Jul 2024 10:32:56 +0000
Message-ID: <313973.rc1676803671@nixpkgs.nixlore.dev>
In-Reply-To: <313973.rc1660572168@nixpkgs.nixlore.dev>
References: <313973@nixpkgs.nixlore.dev> <313973.rc1660572168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313973#discussion_r1676803671
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix b/pkgs/applications/networking/instant-messengers/teams-for-linux/default.nix
> @@ -48,9 +61,13 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> +    # darwin needs a writable electron directory
> +    cp -r ${electronDist} electron-dist
> +    chmod -R u+w electron-dist
> +

If we decide we want to sacrifice some simplicity to lower disk space usage on Linux, then we should changed it.
Until then, I'd rather stay with the current, simpler logic.
