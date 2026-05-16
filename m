From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sat, 16 May 2026 11:25:59 +0000
Message-ID: <371556.c4466701322@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4466701322
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure you `gappsWrapperArgs` get's populated in `postFixup`. So you need to wrap the program in `postFixup` phase.

I added a simple print to check:
```nix
  echo "gappsWrapperArgs:"
  for arg in "''${gappsWrapperArgs[@]}"; do
    echo "  $arg"
  done
```
Both in `installPhase` and `postFixup` and the result is the following:
```nix
...
Running phase: installPhase
gappsWrapperArgs:
  --prefix
  GIO_EXTRA_MODULES
  :
  /nix/store/35546s9rph83k81mmagfssbr2ml0ai12-dconf-0.49.0-lib/lib/gio/modules
  --prefix
  GIO_EXTRA_MODULES
  :
  /nix/store/d0mx3r6vfwrafpmp372fwa8zmymp82h9-glib-networking-2.80.1/lib/gio/modules
  --prefix
  GIO_EXTRA_MODULES
  :
  /nix/store/35546s9rph83k81mmagfssbr2ml0ai12-dconf-0.49.0-lib/lib/gio/modules
  --prefix
  GIO_EXTRA_MODULES
  :
  /nix/store/d0mx3r6vfwrafpmp372fwa8zmymp82h9-glib-networking-2.80.1/lib/gio/modules
Running phase: gappsWrapperArgsHook
...
Running phase: fixupPhase
...
gappsWrapperArgs:
  --prefix
  GIO_EXTRA_MODULES
  :
  /nix/store/35546s9rph83k81mmagfssbr2ml0ai12-dconf-0.49.0-lib/lib/gio/modules
  --prefix
  GIO_EXTRA_MODULES
  :
  /nix/store/d0mx3r6vfwrafpmp372fwa8zmymp82h9-glib-networking-2.80.1/lib/gio/modules
  --prefix
  GIO_EXTRA_MODULES
  :
  /nix/store/35546s9rph83k81mmagfssbr2ml0ai12-dconf-0.49.0-lib/lib/gio/modules
  --prefix
  GIO_EXTRA_MODULES
  :
  /nix/store/d0mx3r6vfwrafpmp372fwa8zmymp82h9-glib-networking-2.80.1/lib/gio/modules
  --set
  GDK_PIXBUF_MODULE_FILE
  /nix/store/6r0krhrml6hz987s40kbqczq5923i7ix-librsvg-2.61.3/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache
  --prefix
  XDG_DATA_DIRS
  :
  /nix/store/v5s2sldwj887dm1cn928fzrpnb84pkf8-gsettings-desktop-schemas-49.1/share/gsettings-schemas/gsettings-desktop-schemas-49.1:/nix/store/q43d6pbb9qxyhj6hq4id5mdg6gfrz6gv-gtk+3-3.24.51/share/gsettings-schemas/gtk+3-3.24.51
  --prefix
  XDG_DATA_DIRS
  :
  /nix/store/qfph6bgjnackil1pgrxfydyfq7px20lb-wifiman-1.2.8/share
...
```
As you can see the order matters `gappsWrapperArgsHook` runs after `installPhase`
