From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:46:32 +0000
Message-ID: <374302.rc2091935393@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091935393
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> +       input: 'appmenu.desktop.in',
> +       output: 'appmenu.desktop',
> +@@ -46,7 +46,7 @@ if budgie_found
> +       input: 'appmenu-budgie.desktop.in',
> +       output: 'appmenu-budgie.plugin',
> +       kwargs: desktop_kwargs,
> +-      install_dir: budgie_applet_libdir
> ++      install_dir: get_option('datadir') / 'budgie-desktop' / 'plugins' / 'budgie-appmenu-plugin'

This should be in `libdir`, not `datadir` https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/blob/25.04/applets/meson.build?ref_type=tags#L32

As, again, there are [no specific variables](https://github.com/BuddiesOfBudgie/budgie-desktop/blob/f0d30bc83f1a498f769bd09e08210ba04e45a419/src/plugin/panel/meson.build#L103-L116), the `budgie_applet_libdir` should be patched to use `libdir` variable, or just set `env.PKG_CONFIG_BUDGIE_1_0_LIBDIR = "${placeholder "out"}/lib";`
