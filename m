From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-keyring: support cross compilation
Date: Wed, 15 May 2024 08:51:53 +0000
Message-ID: <311773.rc1601226848@nixpkgs.nixlore.dev>
In-Reply-To: <311773.patch.1ad936e7ce78@nixpkgs.nixlore.dev>
References: <311773@nixpkgs.nixlore.dev> <311773.patch.1ad936e7ce78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311773#discussion_r1601226848
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
> @@ -72,6 +75,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs build
> +    addToSearchPath ACLOCAL_PATH ${lib.getDev libgcrypt}/share/aclocal

Why is this not handled by the automake setup hook?
