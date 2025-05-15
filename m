From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 05:49:32 +0000
Message-ID: <374302.rc2090305062@nixpkgs.nixlore.dev>
In-Reply-To: <374302.rc2071196249@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.rc2071196249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2090305062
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

Finally got some time to look at this

You are right! I just got confused from where you took `mate-panel/applets`
