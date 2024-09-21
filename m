From: "smartens83" <smartens83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Orca Slicer 2.1.1 not starting with Unknown GPU error
Date: Sat, 21 Sep 2024 21:00:44 +0000
Message-ID: <343580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343580
X-GitHub-Login: smartens83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I've installed Orca Slicer v 2.1.1 from the unstable packages and tried to start it.
It show the splash screen for a few seconds, throws a few Gtk-CRITICAL Error messages and throws me out with the following error:
```bash
*[main][~/git/nix-config]$ orca-slicer
[2024-09-21 22:42:49.666600] [0x00007fabe44f2900] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
add font of NanumGothic-Regular returns 1
add font of NanumGothic-Bold returns 1

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.845: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.846: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.846: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.847: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.848: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.848: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.849: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.850: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.851: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed

(orca-slicer:145530): Gtk-CRITICAL **: 22:42:49.851: gtk_cell_layout_get_cells: assertion 'GTK_IS_CELL_LAYOUT (cell_layout)' failed
ac: Unknown GPU, using 0 for raster_config
Cannot find target for triple amdgcn-- Unable to find target for this triple (no targets are registered)
[1]    145530 segmentation fault (core dumped)  orca-slicer
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Install orca-slicer
2. start it (in my situation via console)

### Expected behavior
Orca Slicer to be started and get behind the splash screen

### Additional context
I'm using NixOS 24.05, but use nixos-unstable for orca-slicer and a few other packages.

I have an AMD Radeon RX 6900 XT GPU and installed it with this settings:
```
# Install AMD Graphics Card Driver                                                                                                                                                                                                                                                                                                                                                                                                                                                          
hardware.opengl = {                                                                                                                                                                                                                                                   
  enable = true;                                                                                                                                                                                                                                                       
  driSupport = true;                                                                                                                                                                                                                                                  
  driSupport32Bit = true;                                                                                                                                                                                                                                             
};                                                                                                                                                                                                                                                                    

hardware.amdgpu.opencl.enable = true;
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.7, NixOS, 24.05 (Uakari), 24.05.20240920.944b2ae`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/mvz96grv31nxq69ldw5a5pn2qh1s6ca6-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343580
