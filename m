From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: add support for more image formats
Date: Wed, 13 Nov 2024 18:20:40 +0000
Message-ID: <355248.rc1840962624@nixpkgs.nixlore.dev>
In-Reply-To: <355248.rc1838577993@nixpkgs.nixlore.dev>
References: <355248@nixpkgs.nixlore.dev> <355248.rc1838577993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355248#discussion_r1840962624
X-GitHub-Login: Ma27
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

With structured attrs non-`env` things are only bash variables and not env variables anymore.
I failed to find good documentation on it unfortunately, the best explanation I found after a quick search is the following post on my former employer's blog: https://nixos.mayflower.consulting/blog/2020/01/20/structured-attrs/
