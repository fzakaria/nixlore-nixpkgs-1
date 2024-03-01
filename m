From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep: replace custom builder with hooks
Date: Fri, 01 Mar 2024 12:58:17 +0000
Message-ID: <275111.rc1508951937@nixpkgs.nixlore.dev>
In-Reply-To: <275111.patch.4d3910b48038@nixpkgs.nixlore.dev>
References: <275111@nixpkgs.nixlore.dev> <275111.patch.4d3910b48038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275111#discussion_r1508951937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnustep/back/default.nix b/pkgs/desktops/gnustep/back/default.nix
> @@ -1,26 +1,35 @@
> [...]
> -gsmakeDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "gnustep-back";
>    version = "0.30.0";
>  
>    src = fetchzip {
> -    url = "ftp://ftp.gnustep.org/pub/gnustep/core/${pname}-${version}.tar.gz";
> +    url = "ftp://ftp.gnustep.org/pub/gnustep/core/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

```suggestion
    url = "ftp://ftp.gnustep.org/pub/gnustep/core/gnustep-back-${finalAttrs.version}.tar.gz";
```
appending things like wrapped to pname will break the download url
