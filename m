From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xournalpp stopped working in Nixos-23.11
Date: Fri, 29 Dec 2023 07:24:28 +0000
Message-ID: <277478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277478
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
xournalpp-1.2.2 fails with the following log in console
```console
xopp-Message: 10:12:46.185: TEXTDOMAINDIR = (null), Platform-specific locale dir = /nix/store/0xp5v0gdk4cg5n2s1alsn2qp9nqi11n0-xournalpp-1.2.2/share/xournalpp/../locale, chosen directory = /nix/store/0xp5v0gdk4cg5n2s1alsn2qp9nqi11n0-xournalpp-1.2.2/share/xournalpp/../locale
ALSA lib pcm.c:2737:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2737:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2737:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_route.c:877:(find_matching_chmap) Found no matching channel map
ALSA lib pcm_dmix.c:972:(snd_pcm_dmix_open) The dmix plugin supports only playback stream
ALSA lib pcm_dmix.c:972:(snd_pcm_dmix_open) The dmix plugin supports only playback stream
ALSA lib pcm_dmix.c:999:(snd_pcm_dmix_open) unable to open slave
ALSA lib pcm_dmix.c:972:(snd_pcm_dmix_open) The dmix plugin supports only playback stream
ALSA lib pcm_dmix.c:999:(snd_pcm_dmix_open) unable to open slave
xopp-Message: 10:12:46.246: Plugin "MigrateFontSizes" UI initialized
**
Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme oxygen (gtk-icon-theme-error-quark, 0)
Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:495:ensure_surface_for_gicon: assertion failed (error == NULL): Icon 'image-missing' not present in theme oxygen (gtk-icon-theme-error-quark, 0)

(com.github.xournalpp.xournalpp:2518127): xopp-WARNING **: 10:12:46.339: [Crash Handler] Crashed with signal 6

(com.github.xournalpp.xournalpp:2518127): xopp-WARNING **: 10:12:46.339: [Crash Handler] Wrote crash log to: /home/dvyal/.cache/xournalpp/errorlogs/errorlog.20231229-101246.log
sh: line 1: addr2line: command not found
<skipped>
sh: line 1: addr2line: command not found

(com.github.xournalpp.xournalpp:2518127): xopp-WARNING **: 10:12:46.421: Trying to emergency save the current open document…

(com.github.xournalpp.xournalpp:2518127): xopp-WARNING **: 10:12:46.421: Successfully saved document to "/home/dvyal/.config/xournalpp/emergencysave.xopp"
```
errorlog contains some suspicious entries showing gtk3 and gtk2 are mixed. I don't know is it a normal situation or not.
```console
% cat /home/dvyal/.cache/xournalpp/errorlogs/errorlog.20231229-101246.log                                                                                 ~ 
Date: Fri Dec 29 10:12:46 2023
Error: signal 6
Xournal++ version 1.2.2
Gtk version 3.24.38

[bt]: (0) xournalpp() [0x4ca70f]
[bt]: (1) /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(+0x3da70) [0x7fb643c55a70]
[bt]: (2) /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(+0x8cd7c) [0x7fb643ca4d7c]
[bt]: (3) /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(raise+0x16) [0x7fb643c559c6]
[bt]: (4) /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(abort+0xd7) [0x7fb643c3e8fa]
[bt]: (5) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0(+0x22fdb) [0x7fb64449afdb]
[bt]: (6) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0(g_assertion_message_error+0xb1) [0x7fb644502651]
[bt]: (7) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1cb158) [0x7fb644bcb158]
[bt]: (8) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1cb647) [0x7fb644bcb647]
[bt]: (9) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1cb95e) [0x7fb644bcb95e]
[bt]: (10) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1dfa4d) [0x7fb644bdfa4d]
[bt]: (11) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x12da33) [0x7fb644b2da33]
[bt]: (12) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x132dc8) [0x7fb644b32dc8]
[bt]: (13) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1e0173) [0x7fb644be0173]
[bt]: (14) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3c33) [0x7fb644ca3c33]
[bt]: (15) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height_and_baseline_for_width+0xa5) [0x7fb644ca4325]
[bt]: (16) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x12da33) [0x7fb644b2da33]
[bt]: (17) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x132dc8) [0x7fb644b32dc8]
[bt]: (18) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0xe7633) [0x7fb644ae7633]
[bt]: (19) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3c33) [0x7fb644ca3c33]
[bt]: (20) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height+0x81) [0x7fb644ca3461]
[bt]: (21) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3b16) [0x7fb644ca3b16]
[bt]: (22) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height_and_baseline_for_width+0xa5) [0x7fb644ca4325]
[bt]: (23) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a4417) [0x7fb644ca4417]
[bt]: (24) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x302f8d) [0x7fb644d02f8d]
[bt]: (25) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x12da33) [0x7fb644b2da33]
[bt]: (26) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x132dc8) [0x7fb644b32dc8]
[bt]: (27) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x301346) [0x7fb644d01346]
[bt]: (28) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3b16) [0x7fb644ca3b16]
[bt]: (29) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height_and_baseline_for_width+0xa5) [0x7fb644ca4325]
[bt]: (30) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0xd9d08) [0x7fb644ad9d08]
[bt]: (31) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x12da33) [0x7fb644b2da33]
[bt]: (32) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x132dc8) [0x7fb644b32dc8]
[bt]: (33) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0xd9063) [0x7fb644ad9063]
[bt]: (34) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3c33) [0x7fb644ca3c33]
[bt]: (35) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height+0x81) [0x7fb644ca3461]
[bt]: (36) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0xd4421) [0x7fb644ad4421]
[bt]: (37) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3b16) [0x7fb644ca3b16]
[bt]: (38) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height+0x81) [0x7fb644ca3461]
[bt]: (39) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x36a7ea) [0x7fb644d6a7ea]
[bt]: (40) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0xcc91c) [0x7fb644acc91c]
[bt]: (41) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3b16) [0x7fb644ca3b16]
[bt]: (42) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height_and_baseline_for_width+0xa5) [0x7fb644ca4325]
[bt]: (43) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a4417) [0x7fb644ca4417]
[bt]: (44) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x36c704) [0x7fb644d6c704]
[bt]: (45) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x370d9a) [0x7fb644d70d9a]
[bt]: (46) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0xccd3f) [0x7fb644accd3f]
[bt]: (47) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x160) [0x7fb6445d84f0]
[bt]: (48) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(+0x2a1bd) [0x7fb6445eb1bd]
[bt]: (49) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(+0x2bb8c) [0x7fb6445ecb8c]
[bt]: (50) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x32) [0x7fb6445f2832]
[bt]: (51) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7fb6445f28df]
[bt]: (52) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_realize+0x127) [0x7fb644d61127]
[bt]: (53) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x36eb92) [0x7fb644d6eb92]
[bt]: (54) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x160) [0x7fb6445d84f0]
[bt]: (55) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(+0x2a1bd) [0x7fb6445eb1bd]
[bt]: (56) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(+0x2bb8c) [0x7fb6445ecb8c]
[bt]: (57) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x32) [0x7fb6445f2832]
[bt]: (58) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7fb6445f28df]
[bt]: (59) /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_show+0xa6) [0x7fb644d5adc6]
[bt]: (60) xournalpp() [0x4d30a1]
[bt]: (61) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_closure_invoke+0x160) [0x7fb6445d84f0]
[bt]: (62) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(+0x2a4ad) [0x7fb6445eb4ad]
[bt]: (63) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(+0x2bb8c) [0x7fb6445ecb8c]
[bt]: (64) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_signal_emit_valist+0x32) [0x7fb6445f2832]
[bt]: (65) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgobject-2.0.so.0(g_signal_emit+0x8f) [0x7fb6445f28df]
[bt]: (66) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0(g_application_register+0x112) [0x7fb644737542]
[bt]: (67) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0(+0xe890a) [0x7fb64473790a]
[bt]: (68) /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libgio-2.0.so.0(g_application_run+0x146) [0x7fb644737c66]
[bt]: (69) xournalpp(_ZN11XournalMain3runEiPPc+0x639) [0x4cf519]
[bt]: (70) /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(+0x27fce) [0x7fb643c3ffce]
[bt]: (71) /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(__libc_start_main+0x89) [0x7fb643c40089]
[bt]: (72) xournalpp(_start+0x25) [0x4c9635]


Try to get a better stracktrace...
[bt] #1 xournalpp() [0x4cadf8]
[bt] #2 /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(+0x3da70) [0x7fb643c55a70]
[bt] #3 /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(+0x8cd7c) [0x7fb643ca4d7c]
[bt] #4 /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(raise+0x16) [0x7fb643c559c6]
[bt] #5 /nix/store/qn3ggz5sf3hkjs2c797xf7nan3amdxmp-glibc-2.38-27/lib/libc.so.6(abort+0xd7) [0x7fb643c3e8fa]
[bt] #6 /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0(+0x22fdb) [0x7fb64449afdb]
[bt] #7 /nix/store/5qxy21wbd1n391y8wrf2djyjkiz1bs16-glib-2.78.1/lib/libglib-2.0.so.0(g_assertion_message_error+0xb1) [0x7fb644502651]
[bt] #8 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1cb158) [0x7fb644bcb158]
[bt] #9 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1cb647) [0x7fb644bcb647]
[bt] #10 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1cb95e) [0x7fb644bcb95e]
[bt] #11 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1dfa4d) [0x7fb644bdfa4d]
[bt] #12 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x12da33) [0x7fb644b2da33]
[bt] #13 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x132dc8) [0x7fb644b32dc8]
[bt] #14 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x1e0173) [0x7fb644be0173]
[bt] #15 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3c33) [0x7fb644ca3c33]
[bt] #16 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height_and_baseline_for_width+0xa5) [0x7fb644ca4325]
[bt] #17 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x12da33) [0x7fb644b2da33]
[bt] #18 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x132dc8) [0x7fb644b32dc8]
[bt] #19 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0xe7633) [0x7fb644ae7633]
[bt] #20 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3c33) [0x7fb644ca3c33]
[bt] #21 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height+0x81) [0x7fb644ca3461]
[bt] #22 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3b16) [0x7fb644ca3b16]
[bt] #23 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height_and_baseline_for_width+0xa5) [0x7fb644ca4325]
[bt] #24 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a4417) [0x7fb644ca4417]
[bt] #25 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x302f8d) [0x7fb644d02f8d]
[bt] #26 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x12da33) [0x7fb644b2da33]
[bt] #27 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x132dc8) [0x7fb644b32dc8]
[bt] #28 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x301346) [0x7fb644d01346]
[bt] #29 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0x2a3b16) [0x7fb644ca3b16]
[bt] #30 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(gtk_widget_get_preferred_height_and_baseline_for_width+0xa5) [0x7fb644ca4325]
[bt] #31 /nix/store/1jkmjwd4d5c9x520kw2wzpw09bfcldcq-gtk+3-3.24.38/lib/libgtk-3.so.0(+0xd9d08) [0x7fb644ad9d08]


Execution log:

DEBUG   : GLib-GIO :: Using cross-namespace EXTERNAL authentication (this will deadlock if server is GDBus < 2.73.3)
DEBUG   : GLib :: unsetenv() is not thread-safe and should not be used after threads are created
DEBUG   : GLib-GIO :: _g_io_module_get_default: Found default implementation local (GLocalVfs) for ‘gio-vfs’
MESSAGE : xopp :: TEXTDOMAINDIR = (null), Platform-specific locale dir = /nix/store/0xp5v0gdk4cg5n2s1alsn2qp9nqi11n0-xournalpp-1.2.2/share/xournalpp/../locale, chosen directory = /nix/store/0xp5v0gdk4cg5n2s1alsn2qp9nqi11n0-xournalpp-1.2.2/share/xournalpp/../locale
INFO    : xopp :: Loading plugins from: /nix/store/0xp5v0gdk4cg5n2s1alsn2qp9nqi11n0-xournalpp-1.2.2/share/xournalpp/plugins
INFO    : xopp :: Loading plugins from: /home/dvyal/.config/xournalpp/plugins
MESSAGE : xopp :: Plugin "MigrateFontSizes" UI initialized
WARNING : xopp :: [Crash Handler] Crashed with signal 6
WARNING : xopp :: [Crash Handler] Wrote crash log to: /home/dvyal/.cache/xournalpp/errorlogs/errorlog.20231229-101246.log
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-env -iA xournalpp
2. xournalpp

### Notify maintainers
@andrew-d  @sikmir

### Metadata
```console
% nix-shell -p nix-info --run "nix-info -m"                                                           
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.68, NixOS, 23.11 (Tapir), 23.11.git.d65bceaee0fbM`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(dvyal): `""`
 - channels(root): `""`
 - channels(test): `""`
 - nixpkgs: `/home/dvyal/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/277478
