From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: use default configure script on windows
Date: Fri, 07 Feb 2025 07:37:20 +0000
Message-ID: <366922.rc1946077582@nixpkgs.nixlore.dev>
In-Reply-To: <366922.patch.f3d9b73059fc@nixpkgs.nixlore.dev>
References: <366922@nixpkgs.nixlore.dev> <366922.patch.f3d9b73059fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366922#discussion_r1946077582
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
> @@ -43,6 +43,8 @@ stdenv.mkDerivation (finalAttrs: {
>        hash = "sha256-mpOyt9/ax3zrpaVYpYDnRmfdb+3kWFuR7vtg8Dty3yM=";
>      };
>  
> +  patches = lib.optional stdenv.hostPlatform.isWindows ./mingw-shared.patch;

```suggestion
  patches = lib.optionals stdenv.hostPlatform.isWindows [
    ./mingw-shared.patch
  ];
```
Prefer using `optionals` even for a single element.
It is easier to extend afterwards as it makes diff shorter.
