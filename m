From: "pcasaretto" <pcasaretto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Imhex darwin
Date: Sat, 27 Jul 2024 21:17:57 +0000
Message-ID: <330303.rc1694018943@nixpkgs.nixlore.dev>
In-Reply-To: <330303.rc1693913820@nixpkgs.nixlore.dev>
References: <330303@nixpkgs.nixlore.dev> <330303.rc1693913820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330303#discussion_r1694018943
X-GitHub-Login: pcasaretto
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

It seems it was copied from the official about
https://github.com/user-attachments/assets/9a45e0b5-a0ec-490a-ad5c-ae186eaca7c7
https://github.com/WerWolv/ImHex
