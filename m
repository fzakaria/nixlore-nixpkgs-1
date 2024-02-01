From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: Wrap executables in environment containing numpy
Date: Thu, 01 Feb 2024 07:43:55 +0000
Message-ID: <285391.rc1473932533@nixpkgs.nixlore.dev>
In-Reply-To: <285391.patch.76fd69c674dc@nixpkgs.nixlore.dev>
References: <285391@nixpkgs.nixlore.dev> <285391.patch.76fd69c674dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285391#discussion_r1473932533
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -190,8 +190,10 @@ stdenv.mkDerivation (finalAttrs: {
>        ++ darwinDeps
>        ++ nonDarwinDeps;
>  
> +  pythonPath = [ python3 python3.pkgs.numpy ];

I think `python3` path is not needed here.

```suggestion
  pythonPath = [ python3.pkgs.numpy ];
```
