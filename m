From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corefonts: fix macOS build
Date: Fri, 10 Nov 2023 10:30:48 +0000
Message-ID: <265716.rc1389220227@nixpkgs.nixlore.dev>
In-Reply-To: <265716.patch.54cf6849c9e8@nixpkgs.nixlore.dev>
References: <265716@nixpkgs.nixlore.dev> <265716.patch.54cf6849c9e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265716#discussion_r1389220227
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/corefonts/default.nix b/pkgs/data/fonts/corefonts/default.nix
> @@ -51,12 +53,15 @@ stdenv.mkDerivation {
> [...]
>      mv georgiai.ttf  Georgia_Italic.ttf
>      mv georgiaz.ttf  Georgia_Bold_Italic.ttf
> -    mv impact.ttf    Impact.ttf
> -    mv tahoma.ttf    Tahoma.ttf
> +    mv impact.ttf        Impact.ttf.tmp
> +    mv Impact.ttf.tmp    Impact.ttf
> +    mv tahoma.ttf        Tahoma.ttf.tmp
> +    mv Tahoma.ttf.tmp    Tahoma.ttf

```suggestion
    mv impact.ttf    Impact.ttf.tmp
    mv Impact.ttf.tmp Impact.ttf
    mv tahoma.ttf    Tahoma.ttf.tmp
    mv Tahoma.ttf.tmp Tahoma.ttf
```
