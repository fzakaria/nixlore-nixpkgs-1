From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-color-manager: fix cross compilation
Date: Fri, 31 May 2024 09:04:44 +0000
Message-ID: <316096.rc1622018459@nixpkgs.nixlore.dev>
In-Reply-To: <316096.patch.6d7ba969df42@nixpkgs.nixlore.dev>
References: <316096@nixpkgs.nixlore.dev> <316096.patch.6d7ba969df42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316096#discussion_r1622018459
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-color-manager/default.nix b/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
> @@ -37,12 +37,12 @@ stdenv.mkDerivation rec {
> [...]
>      gettext
> +    glib
>      itstool
>      desktop-file-utils
>    ];
>  
>    buildInputs = [
> -    glib

It should still remain here as it is used as a library dependency. GTK probably won't lose glib propagation but it is better to keep it explicit.
