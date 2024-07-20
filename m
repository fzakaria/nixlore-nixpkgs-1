From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/appimage: support both type-1 and type-2 appimages in binfmt
Date: Sat, 20 Jul 2024 20:33:35 +0000
Message-ID: <328662.rc1685532094@nixpkgs.nixlore.dev>
In-Reply-To: <328662.patch.1d1676b2eee6@nixpkgs.nixlore.dev>
References: <328662@nixpkgs.nixlore.dev> <328662.patch.1d1676b2eee6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328662#discussion_r1685532094
X-GitHub-Login: Atemu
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

I don't know the mechanism here well enough but is it perhaps possible to just ignore the lowest byte here?
