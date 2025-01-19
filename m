From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flatpak: 1.14.10 -> 1.16.0
Date: Sun, 19 Jan 2025 06:51:13 +0000
Message-ID: <373891.rc1921484966@nixpkgs.nixlore.dev>
In-Reply-To: <373891.rc1919894519@nixpkgs.nixlore.dev>
References: <373891@nixpkgs.nixlore.dev> <373891.rc1919894519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373891#discussion_r1921484966
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
> @@ -89,163 +108,145 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      pkg-config
> +      validatePkgConfig
> +      wrapGAppsNoGuiHook
> +    ]
> +    ++ lib.optional withGtkDoc gtk-doc
> +    ++ lib.optional withMan libxslt
> +    ++ lib.optional withSELinuxModule bzip2
> +    ++ lib.optionals withDocbookDocs [

We could *maybe* merge the docbook and man outputs, but the gtkdoc stuff requires native binaries to run; I'd rather not block all doc generation behind it. The docbooks and manpages are also different enough that I think distinct options would be a good way to go
