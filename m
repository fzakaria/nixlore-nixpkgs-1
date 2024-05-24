From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.gnome-keyring: support cross compilation
Date: Fri, 24 May 2024 02:20:46 +0000
Message-ID: <311773.rc1612608385@nixpkgs.nixlore.dev>
In-Reply-To: <311773.rc1601226848@nixpkgs.nixlore.dev>
References: <311773@nixpkgs.nixlore.dev> <311773.rc1601226848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311773#discussion_r1612608385
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
> @@ -72,6 +75,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      patchShebangs build
> +    addToSearchPath ACLOCAL_PATH ${lib.getDev libgcrypt}/share/aclocal

oh, or we can just avoid this altogether by not invoking autoconf and using their vendored `configure` instead 🧠
