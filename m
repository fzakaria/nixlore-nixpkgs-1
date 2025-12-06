From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Inkscape: fails to launch on aarch64-darwin
Date: Sat, 06 Dec 2025 04:26:07 +0000
Message-ID: <383860.c3619457777@nixpkgs.nixlore.dev>
In-Reply-To: <383860@nixpkgs.nixlore.dev>
References: <383860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383860#issuecomment-3619457777
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unsuccessful attempts

If you don’t change anything and try to open Inkscape, you’ll get the message:
`Icon 'image-missing' not present in theme Adwaita`,
and no window will open.

If you add:
```
preFixup = ''
  gappsWrapperArgs+=(
    --prefix XDG_DATA_DIRS : "${hicolor-icon-theme}/share" # or adwaita-icon-theme
  )
'';
```
You can expect the startup dialog to appear, but it’s still broken with:
`Icon 'image-missing' not present in theme multicolor`.

The `multicolor` theme is the next generation theme for inkscape, which already includes an [image-missing-symbolic.svg](https://gitlab.com/inkscape/inkscape/-/blob/master/share/icons/multicolor/symbolic/actions/image-missing-symbolic.svg) icon.

https://github.com/user-attachments/assets/1a59dfe9-6625-43f1-8bf6-26cb528f758f

detail log
from cli:
```txt
./result/bin/inkscape
Fontconfig error: Cannot load default config file: No such file: (null)

(org.inkscape.Inkscape:75014): Gtk-WARNING **: 12:24:05.858: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme multicolor (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme multicolor (gtk-icon-theme-error-quark, 0)

Emergency save activated!
Emergency save completed. Inkscape will close now.
If you can reproduce this crash, please file a bug at https://inkscape.org/report
with a detailed description of the steps leading to the crash, so we can fix it.
```
from ui:
```txt
<pre>
 0# Inkscape::Application::crash_handler(int) in /nix/store/q4z6bfsq4wjz3p9vmyzcijddc19lgb98-inkscape-1.4.2/lib/inkscape/libinkscape_base.1.4.2.0.dylib
 1# _sigtramp in /usr/lib/system/libsystem_platform.dylib
 2# pthread_kill in /usr/lib/system/libsystem_pthread.dylib
 3# abort in /usr/lib/system/libsystem_c.dylib
 4# g_assertion_message_expr in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libglib-2.0.0.dylib
 5# g_assertion_message_error in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libglib-2.0.0.dylib
 6# ensure_surface_for_gicon in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
 7# gtk_icon_helper_load_surface in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
 8# _gtk_icon_helper_get_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
 9# gtk_icon_helper_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
10# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
11# gtk_switch_get_content_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
12# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
13# Gtk::Widget_Class::get_preferred_width_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/8flsha2clcz4gfyphihj15hcrkiclis9-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
14# gtk_widget_query_size_for_orientation in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
15# gtk_box_get_content_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
16# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
17# Gtk::Widget_Class::get_preferred_width_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/8flsha2clcz4gfyphihj15hcrkiclis9-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
18# gtk_widget_query_size_for_orientation in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
19# gtk_grid_request_run in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
20# gtk_grid_get_size_for_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
21# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
22# Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/8flsha2clcz4gfyphihj15hcrkiclis9-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
23# gtk_widget_query_size_for_orientation in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
24# gtk_box_get_content_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
25# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
26# Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/8flsha2clcz4gfyphihj15hcrkiclis9-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
27# gtk_widget_query_size_for_orientation in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
28# gtk_box_get_content_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
29# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
30# Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/8flsha2clcz4gfyphihj15hcrkiclis9-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
31# gtk_widget_query_size_for_orientation in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
32# gtk_notebook_measure_stack in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
33# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
34# gtk_box_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
35# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
36# Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/8flsha2clcz4gfyphihj15hcrkiclis9-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
37# gtk_widget_query_size_for_orientation in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
38# gtk_box_get_content_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
39# gtk_css_gadget_get_preferred_size in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
40# gtk_widget_query_size_for_orientation in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
41# gtk_window_get_preferred_height in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
42# Gtk::Widget_Class::get_preferred_height_vfunc_callback(_GtkWidget*, int*, int*) in /nix/store/8flsha2clcz4gfyphihj15hcrkiclis9-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
43# gtk_widget_query_size_for_orientation in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
44# _gtk_widget_get_preferred_size_and_baseline in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
45# gtk_window_compute_configure_request in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
46# gtk_window_move_resize in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
47# Gtk::Container_Class::check_resize_callback(_GtkContainer*) in /nix/store/8flsha2clcz4gfyphihj15hcrkiclis9-gtkmm-3.24.10/lib/libgtkmm-3.0.1.dylib
48# _g_closure_invoke_va in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
49# signal_emit_valist_unlocked in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
50# g_signal_emit in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
51# gtk_container_idle_sizer in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
52# _g_closure_invoke_va in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
53# signal_emit_valist_unlocked in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
54# g_signal_emit in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
55# gdk_frame_clock_paint_idle in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgdk-3.0.dylib
56# gdk_threads_dispatch in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgdk-3.0.dylib
57# g_timeout_dispatch in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libglib-2.0.0.dylib
58# g_main_context_dispatch_unlocked in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libglib-2.0.0.dylib
59# g_main_context_iterate_unlocked in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libglib-2.0.0.dylib
60# g_main_loop_run in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libglib-2.0.0.dylib
61# gtk_dialog_run in /nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib/libgtk-3.0.dylib
62# InkscapeApplication::on_activate() in /nix/store/q4z6bfsq4wjz3p9vmyzcijddc19lgb98-inkscape-1.4.2/lib/inkscape/libinkscape_base.1.4.2.0.dylib
63# Glib::SignalProxyNormal::slot0_void_callback(_GObject*, void*) in /nix/store/rp91qfvksdnajyab124pfa13d8ivjwf3-glibmm-2.66.8/lib/libglibmm-2.4.1.dylib
64# g_closure_invoke in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
65# signal_emit_unlocked_R in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
66# signal_emit_valist_unlocked in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
67# g_signal_emit in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgobject-2.0.0.dylib
68# g_application_activate in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgio-2.0.0.dylib
69# g_application_real_local_command_line in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgio-2.0.0.dylib
70# g_application_run in /nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib/libgio-2.0.0.dylib
71# main in /nix/store/q4z6bfsq4wjz3p9vmyzcijddc19lgb98-inkscape-1.4.2/bin/.inkscape-wrapped
</pre>
<details><summary>System info</summary>
Inkscape 1.4.2 (ebf0e940d0, 2025-05-08)

                      Compile  (Run)
    GLib version:     2.86.1
    GTK version:      3.24.51 (3.24.51)
    glibmm version:   2.66.8
    gtkmm version:    3.24.10
    libxml2 version:  2.15.1
    libxslt version:  1.1.43
    Cairo version:    1.18.4 (1.18.4)
    Pango version:    1.57.0 (1.57.0)
    HarfBuzz version: 12.1.0 (12.1.0)

    OS version:       macOS 26.1 (25B78) arm64
</details>
```
