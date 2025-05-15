From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:48:19 +0000
Message-ID: <374302.rc2091937678@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091937678
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> +index dff3bf3..cb90daf 100644
> +--- a/subprojects/appmenu-gtk-module/src/gtk-3.0/meson.build
> ++++ b/subprojects/appmenu-gtk-module/src/gtk-3.0/meson.build
> +@@ -2,5 +2,4 @@ gtk3_module = shared_module(
> +     'appmenu-gtk-module', module_sources,
> +     dependencies: gtk3_parser_dep,
> +     install: true,
> +-    install_dir: join_paths(gtk3.get_variable(pkgconfig:'libdir'),'gtk-3.0','modules')

Same as above, patch or set `env.PKG_CONFIG_GTK__3_0_LIBDIR = "${placeholder "out"}/lib";`
