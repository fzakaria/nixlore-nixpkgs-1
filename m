From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2022-10-18 -> unstable-2023-11-28
Date: Wed, 27 Dec 2023 15:52:58 +0000
Message-ID: <277128.rc1437121727@nixpkgs.nixlore.dev>
In-Reply-To: <277128.patch.cda679ef0cd4@nixpkgs.nixlore.dev>
References: <277128@nixpkgs.nixlore.dev> <277128.patch.cda679ef0cd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277128#discussion_r1437121727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mapnik/default.nix b/pkgs/development/libraries/mapnik/default.nix
> @@ -83,8 +78,11 @@ stdenv.mkDerivation rec {
> [...]
>    cmakeFlags = [
>      # Would require qt otherwise.
> -    "-DBUILD_DEMO_VIEWER=OFF"
> +    "-DBUILD_DEMO_VIEWER:BOOL=OFF"
> +    "-DFONTS_INSTALL_DIR:PATH=lib/mapnik/fonts"
> +    "-DPLUGINS_INSTALL_DIR:PATH=lib/mapnik/input"
>    ];
> +  doCheck = true;

```suggestion

  doCheck = true;
```
