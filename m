From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bilibili: refactor
Date: Sat, 31 Aug 2024 14:18:18 +0000
Message-ID: <332733.rc1739725517@nixpkgs.nixlore.dev>
In-Reply-To: <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
References: <332733@nixpkgs.nixlore.dev> <332733.patch.c671a808fedf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332733#discussion_r1739725517
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili/package.nix b/pkgs/by-name/bi/bilibili/package.nix
> @@ -32,20 +43,31 @@ stdenv.mkDerivation rec {
>      cp -r usr/share $out/share
>      sed -i "s|Exec=.*|Exec=$out/bin/bilibili|" $out/share/applications/*.desktop
>      cp -r opt/apps/io.github.msojocs.bilibili/files/bin/app $out/opt
> -    makeWrapper ${electron}/bin/electron $out/bin/bilibili \
> +    makeWrapper ${electron_30}/bin/electron $out/bin/bilibili \

```suggestion
    makeWrapper ${lib.getExe electron_30} $out/bin/bilibili \
```
