From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Fri, 23 Aug 2024 13:29:46 +0000
Message-ID: <335277.rc1728981535@nixpkgs.nixlore.dev>
In-Reply-To: <335277.patch.9994e4df96fd@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.patch.9994e4df96fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1728981535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyxxd/package.nix b/pkgs/by-name/ti/tinyxxd/package.nix
> @@ -15,8 +15,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    installFlags = [ "PREFIX=$(out)" ];
>  
> +  # Allow using `tinyxxd` as `xxd` through `tinyxxd.xdd`. This is similar to the Arch packaging.
> +  # https://gitlab.archlinux.org/archlinux/packaging/packages/tinyxxd/-/blob/main/PKGBUILD
> +  postInstall = ''
> +    mkdir -p $xxd/bin
> +    ln -s $out/bin/tinyxxd $xxd/bin/xxd

```suggestion
    ln -s $out/bin/tinyxxd $out/bin/xxd
```
