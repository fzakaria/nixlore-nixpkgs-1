From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spacefm
Date: Mon, 30 Dec 2024 10:58:00 +0000
Message-ID: <369353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369353
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Steps to reproduce the behavior:

1. build spacefm

## Build log

Build Log
```
gcc -DPACKAGE_NAME=\"spacefm\" -DPACKAGE_TARNAME=\"spacefm\" -DPACKAGE_VERSION=\"1.0.6\" -DPACKAGE_STRING=\"spacefm\ 1.0.6\" -DPACKAGE_BUGREPORT=\"\" >
ptk/ptk-clipboard.c: In function 'ptk_clipboard_cut_or_copy_files':
ptk/ptk-clipboard.c:187:13: warning: Deprecated pre-processor symbol: replace with "memmove"
  187 |     g_memmove( &(targets[ n_targets - 2 ]), new_target, sizeof (GtkTargetEntry));
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ptk/ptk-clipboard.c:194:13: warning: Deprecated pre-processor symbol: replace with "memmove"
  194 |     g_memmove( &(targets[ n_targets - 1 ]), new_target, sizeof (GtkTargetEntry));
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ptk/ptk-clipboard.c: In function 'ptk_clipboard_copy_file_list':
ptk/ptk-clipboard.c:240:13: warning: Deprecated pre-processor symbol: replace with "memmove"
  240 |     g_memmove( &(targets[ n_targets - 2 ]), new_target, sizeof (GtkTargetEntry));
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
ptk/ptk-clipboard.c:247:13: warning: Deprecated pre-processor symbol: replace with "memmove"
  247 |     g_memmove( &(targets[ n_targets - 1 ]), new_target, sizeof (GtkTargetEntry));
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
gcc -DPACKAGE_NAME=\"spacefm\" -DPACKAGE_TARNAME=\"spacefm\" -DPACKAGE_VERSION=\"1.0.6\" -DPACKAGE_STRING=\"spacefm\ 1.0.6\" -DPACKAGE_BUGREPORT=\"\" >
gcc -DPACKAGE_NAME=\"spacefm\" -DPACKAGE_TARNAME=\"spacefm\" -DPACKAGE_VERSION=\"1.0.6\" -DPACKAGE_STRING=\"spacefm\ 1.0.6\" -DPACKAGE_BUGREPORT=\"\" >
gcc -DPACKAGE_NAME=\"spacefm\" -DPACKAGE_TARNAME=\"spacefm\" -DPACKAGE_VERSION=\"1.0.6\" -DPACKAGE_STRING=\"spacefm\ 1.0.6\" -DPACKAGE_BUGREPORT=\"\" >
gcc -DPACKAGE_NAME=\"spacefm\" -DPACKAGE_TARNAME=\"spacefm\" -DPACKAGE_VERSION=\"1.0.6\" -DPACKAGE_STRING=\"spacefm\ 1.0.6\" -DPACKAGE_BUGREPORT=\"\" >
gcc -DPACKAGE_NAME=\"spacefm\" -DPACKAGE_TARNAME=\"spacefm\" -DPACKAGE_VERSION=\"1.0.6\" -DPACKAGE_STRING=\"spacefm\ 1.0.6\" -DPACKAGE_BUGREPORT=\"\" >
exo/exo-icon-view.c: In function 'exo_icon_view_init':
exo/exo-icon-view.c:1243:13: warning: Deprecated pre-processor symbol: replace with "G_ADD_PRIVATE"
 1243 |     icon_view->priv = EXO_ICON_VIEW_GET_PRIVATE (icon_view);
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~                 
exo/exo-icon-view.c: In function 'exo_icon_view_key_press_event':
exo/exo-icon-view.c:2686:27: error: assignment to 'GdkWindow *' {aka 'struct _GdkWindow *'} from incompatible pointer type 'GObject *' {aka 'struct _G>
 2686 |     new_event->key.window = g_object_ref (G_OBJECT (gtk_widget_get_window (GTK_WIDGET(icon_view->priv->search_entry))));
      |                           ^
exo/exo-icon-view.c: In function 'exo_icon_view_set_hadjustment':
exo/exo-icon-view.c:3085:34: error: assignment to 'GtkAdjustment *' {aka 'struct _GtkAdjustment *'} from incompatible pointer type 'GObject *' {aka 's>
 3085 |     icon_view->priv->hadjustment = g_object_ref_sink (G_OBJECT (hadj));
      |                                  ^
exo/exo-icon-view.c: In function 'exo_icon_view_set_vadjustment':
exo/exo-icon-view.c:3112:34: error: assignment to 'GtkAdjustment *' {aka 'struct _GtkAdjustment *'} from incompatible pointer type 'GObject *' {aka 's>
 3112 |     icon_view->priv->vadjustment = g_object_ref_sink (G_OBJECT (vadj));
      |                                  ^
make[1]: *** [Makefile:1521: exo/spacefm-exo-icon-view.o] Error 1
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:507: all-recursive] Error 1
```
## Additional context

This is a bug related to use of gcc 14.
Patches are included in upstream debian package version 1.0.6-9
See https://sources.debian.org/patches/spacefm/1.0.6-9/  and scroll down to bottom of the page to see the relevant patch (search for GdkWindow)

See also here:  https://salsa.debian.org/debian/spacefm/-/tree/master/debian/patches?ref_type=heads

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241219.d70bd19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos"`
 - nixpkgs: `/etc/nix/path/nixpkgs`

## Notify maintainers

@jagajaga
@obadz
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369353
