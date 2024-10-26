From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localsend: 1.15.4-unstable-2024-09-25 -> 1.15.4-unstable-2024-10-26
Date: Sat, 26 Oct 2024 17:06:35 +0000
Message-ID: <351448.rc1817891326@nixpkgs.nixlore.dev>
In-Reply-To: <351448.patch.45266ba25da0@nixpkgs.nixlore.dev>
References: <351448@nixpkgs.nixlore.dev> <351448.patch.45266ba25da0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351448#discussion_r1817891326
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/localsend/package.nix b/pkgs/by-name/lo/localsend/package.nix
> @@ -43,16 +44,11 @@ let
> [...]
> -    '';
> -
>      postInstall = ''
>        for s in 32 128 256 512; do
>          d=$out/share/icons/hicolor/''${s}x''${s}/apps
>          mkdir -p $d
> -        ln -s $out/app/data/flutter_assets/assets/img/logo-''${s}.png $d/localsend.png
> +        cp ./assets/img/logo-''${s}.png $d/localsend.png

```suggestion
        ln -s ./assets/img/logo-''${s}.png $d/localsend.png
```
