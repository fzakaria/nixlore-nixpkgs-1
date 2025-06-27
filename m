From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komga: fix WebP images showing yellow tint
Date: Fri, 27 Jun 2025 04:39:11 +0000
Message-ID: <420355.rc2170762669@nixpkgs.nixlore.dev>
In-Reply-To: <420355.patch.5549ec9c59a3@nixpkgs.nixlore.dev>
References: <420355@nixpkgs.nixlore.dev> <420355.patch.5549ec9c59a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420355#discussion_r2170762669
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/komga/package.nix b/pkgs/by-name/ko/komga/package.nix
> @@ -21,7 +22,8 @@ stdenvNoCC.mkDerivation rec {
>    ];
>  
>    buildCommand = ''
> -    makeWrapper ${jdk23_headless}/bin/java $out/bin/komga --add-flags "-jar $src"
> +    makeWrapper ${jdk23_headless}/bin/java $out/bin/komga --add-flags "-jar $src" \
> +      --set LD_LIBRARY_PATH ${libwebp}/lib

```suggestion
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libwebp ]}
```
