From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argyllcms: refactor and fix build on darwin
Date: Thu, 18 Jul 2024 17:00:20 +0000
Message-ID: <327321.rc1683205758@nixpkgs.nixlore.dev>
In-Reply-To: <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
References: <327321@nixpkgs.nixlore.dev> <327321.patch.ce54abfe00b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327321#discussion_r1683205758
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/argyllcms/default.nix b/pkgs/tools/graphics/argyllcms/default.nix
> @@ -15,7 +53,45 @@ stdenv.mkDerivation rec {
> [...]
> +    [
> +      libtiff
> +      libjpeg
> +      libpng
> +      openssl
> +      libusb1
> +    ]
> +    ++ (lib.optionals stdenv.isLinux [

nit: If I'm not mistaken the parenthesis can be omitted:
```suggestion
    ++ lib.optionals stdenv.isLinux [
```
