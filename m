From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: support both type-1 and type-2 appimages in binfmt
Date: Sun, 21 Jul 2024 00:24:40 +0000
Message-ID: <328662.rc1685556279@nixpkgs.nixlore.dev>
In-Reply-To: <328662.rc1685532094@nixpkgs.nixlore.dev>
References: <328662@nixpkgs.nixlore.dev> <328662.rc1685532094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328662#discussion_r1685556279
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/appimage.nix b/nixos/modules/programs/appimage.nix
> @@ -18,16 +23,31 @@ in
> [...]
> +          recognitionType = "magic";
> +          offset = 0;
> +          mask = ''\xff\xff\xff\xff\x00\x00\x00\x00\xff\xff\xff'';
> +        };
> +      in
> +      {
> +        appimage_type_1 = appimage_common // {
> +          magicOrExtension = ''\x7fELF....AI\x01'';

Not sure about that, but I'm referencing appimagelauncher (which I'm also trying to package): https://github.com/TheAssassin/AppImageLauncher/blob/master/resources/binfmt.d/appimagelauncher.conf.in
