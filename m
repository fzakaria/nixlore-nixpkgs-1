From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: add support for more image formats
Date: Tue, 12 Nov 2024 21:43:23 +0000
Message-ID: <355248.rc1838811676@nixpkgs.nixlore.dev>
In-Reply-To: <355248.rc1838577993@nixpkgs.nixlore.dev>
References: <355248@nixpkgs.nixlore.dev> <355248.rc1838577993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355248#discussion_r1838811676
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
> @@ -95,6 +99,16 @@ stdenv.mkDerivation (finalAttrs: {
>      ++ lib.optional stdenv.hostPlatform.isLinux libseccomp
>      ++ lib.optional stdenv.hostPlatform.isDarwin gtk-mac-integration;
>  
> +  # add support for more image formats
> +  GDK_PIXBUF_MODULE_FILE = gnome._gdkPixbufCacheBuilder_DO_NOT_USE {

I would move it under `env` attribute but otherwise looks okay at a glance.

It is okay to use it in Nixpkgs, the name is mostly meant to warn people that the interface is unstable but we can update uses in Nixpkgs if we decide to change it.
