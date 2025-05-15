From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:24:00 +0000
Message-ID: <374302.rc2091906483@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091906483
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> +index fa3df0c..18470ad 100644
> +--- a/data/meson.build
> ++++ b/data/meson.build
> +@@ -3,7 +3,7 @@ cdata.set('CMAKE_INSTALL_FULL_LIBDIR', join_paths(prefix,get_option('libdir')))
> + cdata.set('CMAKE_INSTALL_FULL_DATAROOTDIR', join_paths(prefix,datadir))
> + 
> + if vala_panel_found
> +-    vp_applets_datadir = vp.get_variable(pkgconfig:'applets_data')

Looks like this path is hardcoded so instead of patching, we should just set `env.PKG_CONFIG_VALA_PANEL_APPLETS_DATA = "${placeholder "out"}/share/vala-panel/applets";`, if we decide to add stubs for future vala-panel support.

https://gitlab.com/vala-panel-project/vala-panel/-/blob/4c024f3853a6c56d87775812a4c2f07393751160/ui/meson.build#L59
https://gitlab.com/vala-panel-project/vala-panel/-/blob/4c024f3853a6c56d87775812a4c2f07393751160/meson.build#L32
