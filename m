From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {babl,gegl}: fix cross compilation
Date: Sat, 21 Dec 2024 23:38:47 +0000
Message-ID: <367157.rc1894703388@nixpkgs.nixlore.dev>
In-Reply-To: <367157.patch.55766895aaf7@nixpkgs.nixlore.dev>
References: <367157@nixpkgs.nixlore.dev> <367157.patch.55766895aaf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367157#discussion_r1894703388
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
> @@ -31,6 +31,17 @@ stdenv.mkDerivation (finalAttrs: {
>      ./dev-prefix.patch
>    ];
>  
> +  postPatch = ''

Could you please move it next to other phases like in gegl? For GNOME-adjacent packages, we prefer having all the phases in the bottom, see https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
