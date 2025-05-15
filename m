From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:16:58 +0000
Message-ID: <374302.rc2091897236@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091897236
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> +index fd29a9f..56f89dd 100644
> +--- a/applets/meson.build
> ++++ b/applets/meson.build
> +@@ -4,7 +4,6 @@ if vala_panel_found
> +     vpp = shared_module('appmenu', vp_sources, libres,
> +                     dependencies: [appmenu_dep, vp],
> +                     install: true,
> +-                    install_dir: vp_applets_libdir

Without `install_dir`, the modules will not be installed to correct path.

Not sure what the default is https://mesonbuild.com/Reference-manual_functions.html#shared_module_install_dir
