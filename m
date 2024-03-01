From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] rPackages.pkgdepends: fix compile error
Date: Fri, 01 Mar 2024 09:23:17 +0000
Message-ID: <291230.rc1508711691@nixpkgs.nixlore.dev>
In-Reply-To: <291230.patch.3e1c1ccfc8cb@nixpkgs.nixlore.dev>
References: <291230@nixpkgs.nixlore.dev> <291230.patch.3e1c1ccfc8cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291230#discussion_r1508711691
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1436,6 +1436,12 @@ let
>          patchShebangs src/library/ps/configure
>        '';
>      });
> +
> +    pkgdepends = old.pkgdepends.overrideAttrs (attrs: {
> +      preConfigure = ''

```suggestion
      postPatch = ''
```
