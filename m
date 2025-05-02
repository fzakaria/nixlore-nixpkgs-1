From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Fri, 02 May 2025 07:18:10 +0000
Message-ID: <374302.rc2071203824@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2071196788@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2071196788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2071203824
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

It tries to write into another package’s tree because the above line essentially calls `pkg-config vala-panel --variable applets_data`, which will look into `vala-panel.pc` and see that project’s datadir. It works on other distros because they install everything to `/usr` but since Nix ditched [FHS](https://en.wikipedia.org/wiki/Filesystem_Hierarchy_Standard), we are not so lucky.

Ideally, the project would use [`pkgconfig_define`](https://mesonbuild.com/Reference-manual_returned_dep.html#get_variable_pkgconfig_define) argument to override the `datadir` to its own as described in https://www.bassi.io/articles/2018/03/15/pkg-config-and-paths/ but patching it or overriding it in Nixpkgs will be necessary until then.
