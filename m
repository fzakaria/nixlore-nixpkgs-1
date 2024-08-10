From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpanel: fix cross compilation, enable strictDeps
Date: Sat, 10 Aug 2024 09:52:27 +0000
Message-ID: <333563.rc1712615070@nixpkgs.nixlore.dev>
In-Reply-To: <333563.patch.ab2278add6a1@nixpkgs.nixlore.dev>
References: <333563@nixpkgs.nixlore.dev> <333563.patch.ab2278add6a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333563#discussion_r1712615070
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpanel/default.nix b/pkgs/development/libraries/libpanel/default.nix
> @@ -41,18 +52,23 @@ stdenv.mkDerivation rec {
>    ];
>  
>    mesonFlags = [
> -    "-Dinstall-examples=true"
> +    (lib.mesonBool "install-examples" true)
> +    (lib.mesonEnable "docs" true)

This is already [`auto` by default](https://gitlab.gnome.org/GNOME/libpanel/-/blob/1.6.0/meson_options.txt#L16-18) and we have `auto_features=enabled`.
