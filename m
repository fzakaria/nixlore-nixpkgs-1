From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: only use fuse on linux systems
Date: Wed, 15 May 2024 08:48:39 +0000
Message-ID: <311883.rc1601222203@nixpkgs.nixlore.dev>
In-Reply-To: <311883.patch.75f6aca38b59@nixpkgs.nixlore.dev>
References: <311883@nixpkgs.nixlore.dev> <311883.patch.75f6aca38b59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311883#discussion_r1601222203
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -42,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
>      openssl gnome.adwaita-icon-theme json-glib libsodium
>      harfbuzz python3
>      wayland
> -  ] ++ lib.optionals stdenv.isLinux [ libappindicator-gtk3 libdbusmenu-gtk3 webkitgtk_4_1 ]
> +  ] ++ lib.optionals stdenv.isLinux [ libappindicator-gtk3 libdbusmenu-gtk3 webkitgtk_4_1 fuse3]

```suggestion
  ] ++ lib.optionals stdenv.isLinux [ fuse3 libappindicator-gtk3 libdbusmenu-gtk3 webkitgtk_4_1 ]
```
might as well keep this sorted
