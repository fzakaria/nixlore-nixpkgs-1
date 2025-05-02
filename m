From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Fri, 02 May 2025 07:10:18 +0000
Message-ID: <374302.rc2071196249@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2071196249
X-GitHub-Login: jtojnar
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

This does not look right. Should not it rather be:

```suggestion
+    mate_applet_datadir = get_option('datadir') / 'mate-panel' / 'applets'
```

Same for the other paths.
