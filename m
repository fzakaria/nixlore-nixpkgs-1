From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtshadertools: add mingw support
Date: Fri, 15 Mar 2024 18:01:31 +0000
Message-ID: <296194.rc1526649489@nixpkgs.nixlore.dev>
In-Reply-To: <296194.patch.930ce1226449@nixpkgs.nixlore.dev>
References: <296194@nixpkgs.nixlore.dev> <296194.patch.930ce1226449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296194#discussion_r1526649489
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtshadertools.nix b/pkgs/development/libraries/qt-6/modules/qtshadertools.nix
> @@ -1,8 +1,18 @@
> [...]
>  , qtbase
> +, stdenv
> +, lib
> +, pkgsBuildBuild
>  }:
>  
> +let
> +  isCrossBuild = stdenv.hostPlatform != stdenv.buildPlatform;

Should be `!stdenv.buildPlatform.canExecute stdenv.hostPlatform`, also don't have to be in a let block since it's only used once.
