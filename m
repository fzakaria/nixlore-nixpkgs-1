From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Fri, 02 May 2025 09:27:38 +0000
Message-ID: <374302.rc2071349958@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2071196249@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2071196249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2071349958
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch b/pkgs/by-name/va/vala-panel-appmenu/proper-install-dirs.patch
> @@ -0,0 +1,95 @@
> [...]
> + 	    command : ['git','describe','--tags'],
> + 	    input: 'appmenu.plugin.desktop.in',
> +@@ -19,7 +19,7 @@ if vala_panel_found
> + endif
> + 
> + if mate_found
> +-    mate_applet_datadir = join_paths(mp.get_variable(pkgconfig:'prefix'),datadir,'mate-panel','applets')
> ++    mate_applet_datadir = get_option('datadir') / 'applications'

Is `mate-panel` somehow specific to mate, or is it just an arbitrary name?

I did not test anything except GTK module
