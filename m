From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spatialite_tools: fix build
Date: Thu, 06 Feb 2025 10:07:02 +0000
Message-ID: <379785.rc1944448167@nixpkgs.nixlore.dev>
In-Reply-To: <379785.patch.dc9a868cc144@nixpkgs.nixlore.dev>
References: <379785@nixpkgs.nixlore.dev> <379785.patch.dc9a868cc144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379785#discussion_r1944448167
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spatialite_tools/package.nix b/pkgs/by-name/sp/spatialite_tools/package.nix
> @@ -43,6 +43,10 @@ stdenv.mkDerivation rec {
>      sqlite
>    ];
>  
> +  env = {
> +    NIX_LDFLAGS = "-lxml2" + lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";

```suggestion
    NIX_LDFLAGS = toString [
      "-lxml2"
      (lib.optionalString stdenv.hostPlatform.isDarwin "-liconv")
    ];
```
