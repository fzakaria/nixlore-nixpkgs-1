From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] orca-slicer: 2.0.0 -> 2.1.1
Date: Tue, 16 Jul 2024 08:20:28 +0000
Message-ID: <324086.c2230303774@nixpkgs.nixlore.dev>
In-Reply-To: <324086@nixpkgs.nixlore.dev>
References: <324086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324086#issuecomment-2230303774
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It started crashing for me too, on nixos-unstable. Was working fine before, I can even start it but about 10 seconds into using it it crashes with only `Segmentation Fault` printed to the terminal. @oddlama how did you try to debug with gdb?

EDIT:

For me it crashes also in gdb:
```
Thread 0x7fff077fe6c0 (LWP 889966) exited]
[Thread 0x7fff057fa6c0 (LWP 889972) exited]
[New Thread 0x7fff057fa6c0 (LWP 889984)]
[Thread 0x7fff057fa6c0 (LWP 889984) exited]
No such file or directory

(orca-slicer:889832): Gtk-CRITICAL **: 10:28:18.642: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:889832): Gtk-CRITICAL **: 10:28:18.643: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:889832): Gtk-CRITICAL **: 10:28:18.657: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:889832): Gtk-CRITICAL **: 10:28:18.657: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:889832): Gtk-CRITICAL **: 10:28:18.670: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:889832): Gtk-CRITICAL **: 10:28:18.674: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:889832): Gtk-CRITICAL **: 10:28:18.675: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
[New Thread 0x7fff077fe6c0 (LWP 889996)]
[New Thread 0x7fff07fff6c0 (LWP 889997)]
[New Thread 0x7fff24ff96c0 (LWP 889998)]
[New Thread 0x7ffef002a6c0 (LWP 889999)]
[Thread 0x7fff24ff96c0 (LWP 889998) exited]
[New Thread 0x7ffeef8296c0 (LWP 890002)]
[Thread 0x7ffeef8296c0 (LWP 890002) exited]
[New Thread 0x7ffeef8296c0 (LWP 890005)]
[Thread 0x7ffeef8296c0 (LWP 890005) exited]
[Thread 0x7fff07fff6c0 (LWP 889997) exited]
[New Thread 0x7fff07fff6c0 (LWP 890007)]
[Thread 0x7fff07fff6c0 (LWP 890007) exited]
[Thread 0x7fff077fe6c0 (LWP 889996) exited]
[New Thread 0x7fff07fff6c0 (LWP 890021)]
[Thread 0x7fff07fff6c0 (LWP 890021) exited]
[Thread 0x7ffef002a6c0 (LWP 889999) exited]

Thread 1 "orcaslicer_main" received signal SIGSEGV, Segmentation fault.
0x00007fffe8bb7b32 in webkitWebViewBaseEnterAcceleratedCompositingMode(_WebKitWebViewBase*, WebKit::LayerTreeContext const&) () from /nix/store/wcbpi1j7mfp1vfqhrxw63q142yjpakby-webkitgtk-2.44.2+abi=4.0/lib/libwebkit2gtk-4.0.so.37
(gdb) 
```
So I guess something to do with webkitgtk2?
