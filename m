From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gdm: add package option
Date: Sun, 11 Aug 2024 07:27:42 +0000
Message-ID: <333437.rc1712926231@nixpkgs.nixlore.dev>
In-Reply-To: <333437.rc1712783992@nixpkgs.nixlore.dev>
References: <333437@nixpkgs.nixlore.dev> <333437.rc1712783992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333437#discussion_r1712926231
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gdm/default.nix b/pkgs/desktops/gnome/core/gdm/default.nix
> @@ -193,5 +193,6 @@ stdenv.mkDerivation (finalAttrs: {
>      license = licenses.gpl2Plus;
>      maintainers = teams.gnome.members;
>      platforms = platforms.linux;
> +    mainProgram = "gdm";

I do not think it makes sense to have a primary executable in non-user facing scenarios in the first place. There, you want to be precise what you are calling, not relying on an indirection.
