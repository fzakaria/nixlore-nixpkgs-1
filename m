From: "k3a" <k3a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diffuse: fix missing icons and use absolute path to macos bundle in the diffuse CLI wrapper for macos
Date: Sat, 10 Feb 2024 18:29:00 +0000
Message-ID: <285617.rc1485212899@nixpkgs.nixlore.dev>
In-Reply-To: <285617.rc1484856281@nixpkgs.nixlore.dev>
References: <285617@nixpkgs.nixlore.dev> <285617.rc1484856281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285617#discussion_r1485212899
X-GitHub-Login: k3a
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

This is what I initially tried, and it did not work. Adding it to nativeBuildInputs did not work either. It would compile, but a couple of icons on the toolbar would be missing:

`(.diffuse_impl-wrapped:94355): Gtk-WARNING **: 20:21:23.105: Could not find the icon 'new-2way-merge-symbolic-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.`

What truly works is to use makeWrapperArgs and change the env variable. I'm not sure whether it's usual. However, I discovered that several other packages in inxpkgs do the same thing.
