From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib: fix installing gdb scripts
Date: Sat, 11 May 2024 16:45:32 +0000
Message-ID: <310856.rc1597476223@nixpkgs.nixlore.dev>
In-Reply-To: <310856.rc1597463121@nixpkgs.nixlore.dev>
References: <310856@nixpkgs.nixlore.dev> <310856.rc1597463121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310856#discussion_r1597476223
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glib/gdb_script.patch b/pkgs/development/libraries/glib/gdb_script.patch
> @@ -0,0 +1,46 @@
> [...]
> + gdb_conf = configuration_data()
> + gdb_conf.set('datadir', glib_datadir)
> +@@ -185,7 +184,7 @@ configure_file(
> +   input: 'libgobject-gdb.py.in',
> +   output: 'libgobject-2.0.so.@0@-gdb.py'.format(library_version),
> +   configuration: gdb_conf,
> +-  install_dir: gdb_install_dir,
> ++  install_dir: glib_libdir,

If I understand [the documentation](https://sourceware.org/gdb/current/onlinedocs/gdb.html/objfile_002dgdbdotext-file.html#objfile_002dgdbdotext-file)  correctly, scripts are looked in:
- the folder of the .so file. this is how the script of libstdc++ works.
- the global folder printed by `show data-directory`. It seems to be ${pkgs.gdb}/share/gdb. Meson installs to /nix/store/3xsbahrqqc4fc3gknmjj9j9687n4hiz0-glib-2.80.0/share/gdb/auto-load/ in the hope of writing to this directory, which works on arch but not for us.
