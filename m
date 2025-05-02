From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Fri, 02 May 2025 09:40:57 +0000
Message-ID: <374302.rc2071366140@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2071196788@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2071196788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2071366140
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> +--- a/data/meson.build
> ++++ b/data/meson.build
> +@@ -3,7 +3,7 @@ cdata.set('CMAKE_INSTALL_FULL_LIBDIR', join_paths(prefix,get_option('libdir')))
> + cdata.set('CMAKE_INSTALL_FULL_DATAROOTDIR', join_paths(prefix,datadir))
> + 
> + if vala_panel_found
> +-    vp_applets_datadir = vp.get_variable(pkgconfig:'applets_data')
> ++    vp_applets_datadir = get_option('datadir') / 'applications'

I am suggesting that the preferred solution would be opening a merge request against https://gitlab.com/vala-panel-project/vala-panel-appmenu to use `pkgconfig_define` since then we would not need anything special in Nixpkgs. See https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/6b06341b1465270d784bd68bdc82156b687b8930 for an example.

But if you do not feel like it, the current patch should be fine (after fixing the paths).
