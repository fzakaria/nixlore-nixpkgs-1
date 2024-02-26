From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add mingw32 support qtbase
Date: Mon, 26 Feb 2024 22:45:02 +0000
Message-ID: <287077.rc1503406397@nixpkgs.nixlore.dev>
In-Reply-To: <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
References: <287077@nixpkgs.nixlore.dev> <287077.patch.174ca6a2ea03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287077#discussion_r1503406397
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/modules/qtbase.nix b/pkgs/development/libraries/qt-6/modules/qtbase.nix
> @@ -174,21 +178,26 @@ stdenv.mkDerivation rec {
> [...]
>    ++ lib.optional withGtk3 gtk3
>    ++ lib.optional developerBuild gdb
> -  ++ lib.optional (cups != null) cups
> -  ++ lib.optional (libmysqlclient != null) libmysqlclient
> -  ++ lib.optional (postgresql != null) postgresql;
> +  ++ lib.optional (cups != null && !stdenv.hostPlatform.isMinGW) cups
> +  ++ lib.optional (libmysqlclient != null && !stdenv.hostPlatform.isMinGW) libmysqlclient
> +  ++ lib.optional (postgresql != null && !stdenv.hostPlatform.isMinGW) postgresql;

```suggestion
  ++ lib.optional (cups != null && lib.meta.availableOn stdenv.hostPlatform cups) cups
  ++ lib.optional (libmysqlclient != null && lib.meta.availableOn stdenv.hostPlatform libmysqlclient) libmysqlclient
  ++ lib.optional (postgresql != null && lib.meta.availableOn stdenv.hostPlatform postgresql) postgresql;
```
