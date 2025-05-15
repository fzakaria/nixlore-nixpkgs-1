From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:11:08 +0000
Message-ID: <374302.rc2091890058@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091890058
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/package.nix b/pkgs/by-name/va/vala-panel-appmenu/package.nix
> @@ -0,0 +1,137 @@
> [...]
> +  mesonFlags = [
> +    (lib.mesonEnable "xfce" enableXfce)
> +    (lib.mesonEnable "budgie" enableBudgie)
> +    (lib.mesonEnable "valapanel" enableValapanel)
> +    (lib.mesonEnable "mate" enableMate)
> +    (lib.mesonEnable "jayatana" enableJayatana)
> +    (lib.mesonEnable "appmenu-gtk-module" true)
> +    (lib.mesonOption "appmenu-gtk-module:gtk" "3")

These and the `registrar` appear to be independent packages, not sure why they are included in as subprojects:

https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/blob/master/meson.build?ref_type=heads#L99-101

If we need them, they should become separate packages:

https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/blob/f05d28d805a22a7564895aa178772361c44b6b7a/subprojects/registrar/meson.build
https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/blob/f05d28d805a22a7564895aa178772361c44b6b7a/subprojects/jayatana/meson.build
