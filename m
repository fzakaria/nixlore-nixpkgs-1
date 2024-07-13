From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams-for-linux: add darwin support
Date: Sat, 13 Jul 2024 14:51:01 +0000
Message-ID: <313973.rc1676838219@nixpkgs.nixlore.dev>
In-Reply-To: <313973.rc1660572168@nixpkgs.nixlore.dev>
References: <313973@nixpkgs.nixlore.dev> <313973.rc1660572168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313973#discussion_r1676838219
X-GitHub-Login: JohnRTitor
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

I am not sure here. Nix store is bind mounted as read-only on Linux, so apart from during build phase, it wouldn't even be writable, even by current user.

If it's not needed on Linux, we should not do it.
