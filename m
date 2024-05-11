From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix installing gdb scripts
Date: Sat, 11 May 2024 16:42:05 +0000
Message-ID: <310856.rc1597475911@nixpkgs.nixlore.dev>
In-Reply-To: <310856.rc1597462193@nixpkgs.nixlore.dev>
References: <310856@nixpkgs.nixlore.dev> <310856.rc1597462193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310856#discussion_r1597475911
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/gdb_script.patch b/pkgs/development/libraries/glib/gdb_script.patch
> @@ -0,0 +1,46 @@
> [...]
> ++++ b/gobject/meson.build
> +@@ -176,8 +176,7 @@ gobject_query = executable('gobject-query', 'gobject-query.c',
> +   dependencies : [libglib_dep, libgobject_dep])
> + 
> + install_data('gobject_gdb.py',
> +-  install_dir : glib_pkgdatadir / 'gdb',
> +-  install_tag : 'devel',
> ++  install_dir : get_option('datadir') / 'glib-2.0' / 'gdb',

you are right, my bad.
