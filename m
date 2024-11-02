From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 02 Nov 2024 17:58:02 +0000
Message-ID: <351790.rc1826610275@nixpkgs.nixlore.dev>
In-Reply-To: <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1826610275
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -38,12 +38,19 @@ let
> [...]
>    common = {
> -    src = fetchurl {
> -      urls = [
> -        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
> -              "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
> -      ];
> -      hash = "sha256-OHiqDh7QMBwFOw4u5OmtmZxEE0X0iC55vdHI9M6eebk=";
> +    # FIXME revert to official tarballs for TeX-Live 2025

If you prefer to keep the upstream tarballs for the sake of copy-tarballs, we could also patch them with the GitHub diff. The diff is so small we could keep it directly in Nixpkgs (with a comment documenting its source, of course).
