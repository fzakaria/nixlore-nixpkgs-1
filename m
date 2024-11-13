From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: add support for more image formats
Date: Wed, 13 Nov 2024 17:34:47 +0000
Message-ID: <355248.rc1840893996@nixpkgs.nixlore.dev>
In-Reply-To: <355248.rc1838577993@nixpkgs.nixlore.dev>
References: <355248@nixpkgs.nixlore.dev> <355248.rc1838577993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355248#discussion_r1840893996
X-GitHub-Login: midchildan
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

I moved it to `env`. Is this something that is recommended in general?
