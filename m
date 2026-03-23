From: "Rabjerg" <Rabjerg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orca slicer not working
Date: Mon, 23 Mar 2026 17:56:31 +0000
Message-ID: <345590.c4112613895@nixpkgs.nixlore.dev>
In-Reply-To: <345590@nixpkgs.nixlore.dev>
References: <345590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345590#issuecomment-4112613895
X-GitHub-Login: Rabjerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the issue still happens for me. 
Just upgraded to latest. 

`OrcaSlicer-2.3.2-dev`

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.19.5, NixOS, 25.11 (Xantusia), 25.11.8023.4590696c8693`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-25.11"`
 - nixpkgs: `/nix/store/fvmhzr68rxr1hs64a4bagn67w54vd7ms-nixos-25.11/nixos`
```

Start orca-slicer, wait 5-8 seconds, orca-slicer dumps. 

```console
$ orca-slicer 
[2026-03-23 18:37:11.833441] [0x00007fd1bd42ba80] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
add font of NanumGothic-Regular returns 1
add font of NanumGothic-Bold returns 1

(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.500: gtk_widget_set_size_request: assertion 'width >= -1' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.500: gtk_widget_set_size_request: assertion 'width >= -1' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.500: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.500: gtk_widget_set_size_request: assertion 'width >= -1' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.501: gtk_widget_set_size_request: assertion 'width >= -1' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.501: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.501: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.502: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.502: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:12.503: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

########### SNIP ############

(orca-slicer:161975): Gtk-CRITICAL **: 18:37:13.279: gtk_window_resize: assertion 'height > 0' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:13.469: gtk_widget_set_size_request: assertion 'width >= -1' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:13.469: gtk_widget_set_size_request: assertion 'width >= -1' failed
No such file or directory
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:15.025: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:15.025: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:15.026: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:15.027: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:15.028: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:15.029: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
(orca-slicer:161975): Gtk-CRITICAL **: 18:37:15.029: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
Segmentation fault         (core dumped) orca-slicer
```

After removing/renaming `~/.config/OrcaSlicer` orca-slicer works until i connect to a printer with a `fluidd v1.34.4` frontend.  
After configuring and connecting it hangs for about 5-6 seconds before crashing.
