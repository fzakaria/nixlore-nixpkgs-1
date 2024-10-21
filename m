From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Mon, 21 Oct 2024 15:45:12 +0000
Message-ID: <342365.rc1809071696@nixpkgs.nixlore.dev>
In-Reply-To: <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.patch.4c518a525d4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809071696
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,299 @@
> [...]
> +
> +    preBuild = ''
> +      premake5 gmake2 \
> +        --covers=\"${covers_url}\" \
> +        --fields=\"${fields_url}\" \
> +        --no-core \
> +        --pics=\"${pics_url}\" \
> +        --prebuilt-core="${ocgcore}/bin" \

```suggestion
        --prebuilt-core="${lib.getLib ocgcore}/lib" \
```
