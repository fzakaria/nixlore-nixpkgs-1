From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-font-viewer: fix build with clang 16
Date: Sat, 20 Jul 2024 06:39:42 +0000
Message-ID: <328592.rc1685281708@nixpkgs.nixlore.dev>
In-Reply-To: <328592.patch.904c5631f550@nixpkgs.nixlore.dev>
References: <328592@nixpkgs.nixlore.dev> <328592.patch.904c5631f550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328592#discussion_r1685281708
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-font-viewer/package.nix b/pkgs/by-name/gn/gnome-font-viewer/package.nix
> @@ -27,6 +27,9 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  # Suppress incompatible function pointer error when building with clang.

Thanks. If it is [this one](https://gitlab.gnome.org/GNOME/gnome-font-viewer/-/commit/565d795731471c27542bb9ee60820a2d0d15534e), can you add a comment that it is fixed in 47.alpha so that we do not forget to remove it?
