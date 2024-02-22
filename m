From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: switch elfutils in for abandoned libelf
Date: Thu, 22 Feb 2024 17:01:04 +0000
Message-ID: <290034.rc1499578289@nixpkgs.nixlore.dev>
In-Reply-To: <290034.patch.7517f8edd06c@nixpkgs.nixlore.dev>
References: <290034@nixpkgs.nixlore.dev> <290034.patch.7517f8edd06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290034#discussion_r1499578289
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
> @@ -151,6 +151,8 @@ stdenv.mkDerivation (finalAttrs: {
>      "-Dgtk_doc=${lib.boolToString buildDocs}"
>      "-Dnls=enabled"
>      "-Ddevbindir=${placeholder "dev"}/bin"
> +  ] ++ lib.optionals (!stdenv.isLinux) [
> +    "-Dlibelf=disabled"

This controls a few ifdefs in [gio/gresource-tool.c](https://gitlab.gnome.org/GNOME/glib/-/blob/main/gio/gresource-tool.c) only.
