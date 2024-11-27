From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meteo-qt: add .desktop file
Date: Wed, 27 Nov 2024 13:12:30 +0000
Message-ID: <359109.rc1860638571@nixpkgs.nixlore.dev>
In-Reply-To: <359109.patch.167244df67f9@nixpkgs.nixlore.dev>
References: <359109@nixpkgs.nixlore.dev> <359109.patch.167244df67f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359109#discussion_r1860638571
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/meteo-qt/package.nix b/pkgs/by-name/me/meteo-qt/package.nix
> @@ -29,6 +29,10 @@ python3Packages.buildPythonApplication rec {
>      pyqt5
>    ];
>  
> +  postFixup = ''
> +    mv $out/lib/python3*/site-packages/usr/share $out/share

```suggestion
    mv $out/${python3Packages.python.sitePackages}/usr/share $out/share
```
