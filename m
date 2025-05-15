From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vala-panel-appmenu: init at 25.04
Date: Thu, 15 May 2025 20:36:35 +0000
Message-ID: <374302.rc2091922752@nixpkgs.nixlore.dev>
In-Reply-To: <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
References: <374302@nixpkgs.nixlore.dev> <374302.patch.154b0f290fa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374302#discussion_r2091922752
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
> ++    mate_applet_datadir = get_option('datadir') / 'mate-panel' / 'applications'

Since there is [no specific directory variable](https://github.com/mate-desktop/mate-panel/blob/17fd56f0680672f330f06ed566c50e366f51b14a/libmate-panel-applet/libmatepanelapplet-4.0.pc.in) for mate-panel, this should just become:

```suggestion
+    mate_applet_datadir = join_paths(get_variable('prefix'),datadir,'mate-panel','applets')
```

Or simpler:

```suggestion
+    mate_applet_datadir = join_paths(datadir,'mate-panel','applets')
```

Or, alternately, we might just set absolute `"--datadir=${placeholder "out"}/share"` in `mesonFlags` and it will automatically ignore the prefix third-party.
