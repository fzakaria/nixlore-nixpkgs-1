From: "akgrant43" <akgrant43@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glamoroustoolkit: add .desktop entry
Date: Thu, 05 Jun 2025 07:03:43 +0000
Message-ID: <413913.rc2128103775@nixpkgs.nixlore.dev>
In-Reply-To: <413913.patch.1c0e562a5905@nixpkgs.nixlore.dev>
References: <413913@nixpkgs.nixlore.dev> <413913.patch.1c0e562a5905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413913#discussion_r2128103775
X-GitHub-Login: akgrant43
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
> @@ -46,10 +49,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    })
> +  ];
> +
>    installPhase = ''
>      runHook preInstall
>  
>      install -d $out/bin $out/lib
> +    mkdir -p $out/share/icons/hicolor/scalable/apps

Hi @qbit ,
Thanks for the PR!
When I first submitted the original package I used `mkdir` in the same way and was asked to replace it with `install`, so for consistency, would you mind replacing the `mkdir` as well, i.e.:

```
install -d $out/bin $out/lib $out/share/icons/hicolor/scalable/apps
```
