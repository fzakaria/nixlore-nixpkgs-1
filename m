From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 07:30:07 +0000
Message-ID: <330303.rc1693913820@nixpkgs.nixlore.dev>
In-Reply-To: <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.patch.19c568f3871f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1693913820
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imhex/package.nix b/pkgs/by-name/im/imhex/package.nix
> @@ -60,29 +62,33 @@ stdenv.mkDerivation rec {
> [...]
> -    rsync -av --exclude="*_schema.json" ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
> +    cp -aR ${patterns_src}/{constants,encodings,includes,magic,patterns} $out/share/imhex
> +    find $out/share/imhex -name '*_schema.json' -exec rm {} \;
>    '';
>  
>    meta = with lib; {
> -    description = "Hex Editor for Reverse Engineers, Programmers and people who value their retinas when working at 3 AM";
> +    description = "Hex Editor for Reverse Engineers, Programmers";

I think this reads nicer 🙂 
```suggestion
    description = "Hex Editor for Reverse Engineers and Programmers";
```
