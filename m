From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wavebox: 10.124.17-2 -> 10.127.10-2
Date: Wed, 10 Jul 2024 12:28:17 +0000
Message-ID: <324822.rc1672175709@nixpkgs.nixlore.dev>
In-Reply-To: <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
References: <324822@nixpkgs.nixlore.dev> <324822.patch.f6e2d3bece3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324822#discussion_r1672175709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wavebox/default.nix b/pkgs/applications/networking/instant-messengers/wavebox/default.nix
> @@ -1,94 +1,153 @@
> [...]
> +
> +    substituteInPlace $out/share/wavebox.io/$appname/$appname-launcher \
> +      --replace 'CHROME_WRAPPER' 'WRAPPER'
> +    substituteInPlace $out/share/applications/$appname.desktop \
> +      --replace /opt/wavebox.io/wavebox/wavebox-launcher $exe
> +    substituteInPlace $out/share/menu/$appname.menu \
> +      --replace /opt $out/share \
> +      --replace $out/share/wavebox.io/$appname/$appname $exe

```suggestion
      --replace-fail 'CHROME_WRAPPER' 'WRAPPER'
    substituteInPlace $out/share/applications/$appname.desktop \
      --replace-fail /opt/wavebox.io/wavebox/wavebox-launcher $exe
    substituteInPlace $out/share/menu/$appname.menu \
      --replace-fail /opt $out/share \
      --replace-fail $out/share/wavebox.io/$appname/$appname $exe
```
