From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gi-graphene: fix dependency on graphene
Date: Sun, 22 Oct 2023 07:52:03 +0000
Message-ID: <262103.c1774023553@nixpkgs.nixlore.dev>
In-Reply-To: <262103@nixpkgs.nixlore.dev>
References: <262103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262103#issuecomment-1774023553
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've dropped the spurious changes. Sadly, however, I am still unable to build `gi-gtk_4_0_7` with this branch:
```
nix-repl> :b legacyPackages.x86_64-linux.haskellPackages.gi-gdk_4_0_7
error: builder for '/nix/store/iaxjyz0arghym4gayyxkx5r52fnpqi63-gi-gdk-4.0.7.drv' failed with exit code 1;
       last 10 log lines:
...
       For full logs, run 'nix log /nix/store/iaxjyz0arghym4gayyxkx5r52fnpqi63-gi-gdk-4.0.7.drv'.
$ nix log /nix/store/kv2zmqdr1a6wbxch8hxjf9a1rxwqs3r9-gi-gdk-4.0.7.drv | tail -n 15
Using tar found on system at:
/nix/store/89s3w7b4g78989kpzc7sy4phv0nqfira-gnutar-1.35/bin/tar
No uhc found
Error: Setup: Missing dependencies on foreign libraries:
* Missing (or bad) C libraries: gtk-4, pangocairo-1.0, pango-1.0, harfbuzz,
gdk_pixbuf-2.0, cairo-gobject, cairo, graphene-1.0, gio-2.0, gobject-2.0,
glib-2.0
This problem can usually be solved by installing the system packages that
provide these libraries (you may need the "-dev" versions). If the libraries
are already installed but in a non-standard location then you can use the
flags --extra-include-dirs= and --extra-lib-dirs= to specify where they are.If
the library files do exist, it may contain errors that are caught by the C
compiler at the preprocessing stage. In this case you can re-run configure
with the verbosity flag -v3 to see the error messages.

```
I am at quite a loss.
