From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-font-viewer: fix build with clang 16
Date: Sat, 20 Jul 2024 12:59:24 +0000
Message-ID: <328592.rc1685428637@nixpkgs.nixlore.dev>
In-Reply-To: <328592.rc1685281708@nixpkgs.nixlore.dev>
References: <328592@nixpkgs.nixlore.dev> <328592.rc1685281708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328592#discussion_r1685428637
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-font-viewer/package.nix b/pkgs/by-name/gn/gnome-font-viewer/package.nix
> @@ -27,6 +27,9 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  # Suppress incompatible function pointer error when building with clang.

I switched it to use the patch from upstream.
