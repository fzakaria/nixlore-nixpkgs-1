From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffuse: fix missing icons and use absolute path to macos bundle in the diffuse CLI wrapper for macos
Date: Fri, 09 Feb 2024 22:20:36 +0000
Message-ID: <285617.rc1484856281@nixpkgs.nixlore.dev>
In-Reply-To: <285617.patch.b279badb1cea@nixpkgs.nixlore.dev>
References: <285617@nixpkgs.nixlore.dev> <285617.patch.b279badb1cea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285617#discussion_r1484856281
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/diffuse/default.nix b/pkgs/applications/misc/diffuse/default.nix
> @@ -57,6 +58,10 @@ python3.pkgs.buildPythonApplication rec {
>    # to avoid running gtk-update-icon-cache, update-desktop-database and glib-compile-schemas
>    DESTDIR = "/";
>  
> +  makeWrapperArgs = [
> +      "--prefix XDG_DATA_DIRS : ${hicolor-icon-theme}/share"
> +  ];

Does adding `hicolor-icon-theme` to `buildInputs` do the same job?

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/gnome.section.md#icons-ssec-gnome-icons
