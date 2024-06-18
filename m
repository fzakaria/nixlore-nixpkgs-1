From: "EBADBEEF" <EBADBEEF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stream-run / appimage-run / buildFHSEnv cannot find gstreamer plugins
Date: Tue, 18 Jun 2024 03:49:21 +0000
Message-ID: <320680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/320680
X-GitHub-Login: EBADBEEF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked in nixos-23.11, fails in nixos-24.05 and master.

To summarize, inside of a buildFHSEnv environment:
- gstreamer 1.22.12 does not find gst-plugin-scanner, but finds plugins next to libgstreamer-1.0.so (e.g. /lib64/gstreamer-1.0).
- gstreamer 1.24.2 finds gst-plugin-scanner, but canonicalizes the path to gstreamer-1.0.so and then ends up looking for plugins in the store (e.g. /nix/store/xxxx-gstreamer-1.24.2/lib/gstreamer-1.0) and does not find any.

Fails on nixos-24.05 (only relevant logs shown):
```
$ nix shell --impure 'github:NixOS/nixpkgs/nixos-24.05'#steam-run -c steam-run env GST_DEBUG='*:5' gst-play-1.0 /dev/zero
0:00:00.000023585 612897     0x18529fc0 DEBUG           GST_REGISTRY gstregistry.c:1605:priv_gst_get_relocated_libgstreamer: attempting to retrieve libgstreamer-1.0 location using dladdr()
0:00:00.000061848 612897     0x18529fc0 DEBUG           GST_REGISTRY gstregistry.c:1625:priv_gst_get_relocated_libgstreamer: real directory location: /nix/store/n90qk04jw71dk42g7c1ifwdswmbpm3ml-gstreamer-1.24.2/lib
0:00:00.000069111 612897     0x18529fc0 INFO                GST_INIT gst.c:574:init_pre: Initializing GStreamer Core Library version 1.24.2
0:00:00.000074021 612897     0x18529fc0 INFO                GST_INIT gst.c:575:init_pre: Using library installed in /nix/store/n90qk04jw71dk42g7c1ifwdswmbpm3ml-gstreamer-1.24.2/lib
...
0:00:00.000736194 598176     0x2e4942f0 DEBUG           GST_REGISTRY gstregistry.c:1853:scan_and_update_registry: using plugin dir /nix/store/n90qk04jw71dk42g7c1ifwdswmbpm3ml-gstreamer-1.24.2/lib/gstreamer-1.0
...
Failed to create 'playbin' element. Check your GStreamer installation.
```

Works on nixos-23.11 (only relevant logs shown):
```
$ nix shell --impure 'github:NixOS/nixpkgs/nixos-23.11'#steam-run -c steam-run gst-play-1.0 /dev/zero
0:00:00.000034795 598205     0x112f2300 DEBUG           GST_REGISTRY gstregistry.c:1609:priv_gst_get_relocated_libgstreamer: attempting to retrieve libgstreamer-1.0 location using dladdr()
0:00:00.000059923 598205     0x112f2300 LOG             GST_REGISTRY gstregistry.c:1613:priv_gst_get_relocated_libgstreamer: dli_fname: /lib64/libgstreamer-1.0.so.0
0:00:00.000062518 598205     0x112f2300 INFO                GST_INIT gst.c:576:init_pre: Initializing GStreamer Core Library version 1.22.12
0:00:00.000064392 598205     0x112f2300 INFO                GST_INIT gst.c:577:init_pre: Using library installed in /lib64
...
0:00:00.000645983 598205     0x112f2300 DEBUG           GST_REGISTRY gstregistry.c:1771:scan_and_update_registry: using plugin dir /lib64/gstreamer-1.0
...
Now playing /dev/zero
```

The problematic change comes from upstream gstreamer: https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/6322

The change forces gstreamer to canonicalize the path where libgstreamer-1.0.so is found which then makes it look for plugins in the nix store instead of the apparent location it found the library in. However, the change description is also correct; without a canonicalized path, we do not find gst-plugin-scanner on nixos-23.11 (gstreamer 1.22.12) even though plugin loading does work in the end:
```
...
0:00:00.000766071 598205     0x112f2300 DEBUG     GST_PLUGIN_LOADING gstpluginloader.c:579:gst_plugin_loader_spawn: found libgstreamer-1.0 library at /lib64
0:00:00.000768135 598205     0x112f2300 DEBUG     GST_PLUGIN_LOADING gstpluginloader.c:595:gst_plugin_loader_spawn: constructing path to system plugin scanner using plugin dir: 'lib', plugin scanner dir: 'libexec'
0:00:00.000770319 598205     0x112f2300 DEBUG     GST_PLUGIN_LOADING gstpluginloader.c:609:gst_plugin_loader_spawn: using system plugin scanner at /lib64/../libexec/gstreamer-1.0/gst-plugin-scanner
0:00:00.000771922 598205     0x112f2300 LOG       GST_PLUGIN_LOADING gstpluginloader.c:433:gst_plugin_loader_try_helper: Trying to spawn gst-plugin-scanner helper at /lib64/../libexec/gstreamer-1.0/gst-plugin-scanner
0:00:00.001077291 598205     0x112f2300 ERROR     GST_PLUGIN_LOADING gstpluginloader.c:442:gst_plugin_loader_try_helper: Spawning gst-plugin-scanner helper failed: Failed to execute child process “/lib64/../libexec/gstreamer-1.0/gst-plugin-scanner” (No such file or directory)
0:00:00.001087510 598205     0x112f2300 INFO      GST_PLUGIN_LOADING gstpluginloader.c:617:gst_plugin_loader_spawn: No gst-plugin-scanner available, or not working

(gst-play-1.0:598205): GStreamer-WARNING **: 19:45:28.995: External plugin loader failed. This most likely means that the plugin loader helper binary was not found or could not be run. You might need to set the GST_PLUGIN_SCANNER environment variable if your setup is unusual. This should normally not be required though.
...
```

---

A workaround is to pass `profile` to `buildFHSEnv` to set the plugin path (it also works for appimageTools which passes any extra arguments down to buildFHSEnv):
```
profile = ''
  export GST_PLUGIN_SYSTEM_PATH_1_0=/usr/lib/gstreamer-1.0
'';
```

For me, this problem caused the OrcaSlicer appimage to fail when upgrading to nixos-24.05.

---

I'm not really sure what to do, but I'm pretty sure I found the root cause! Hopefully someone has a good idea for fixing it :-)

Some options:
- Make buildFHSEnv aware of wrapGAppsHook GST_PLUGIN_SYSTEM_PATH_1_0 (or introduce some other way for packages to tell buildFHSEnv to set /etc/profile?)
- Set `GST_PLUGIN_SYSTEM_PATH_1_0` (or `GST_PLUGIN_PATH`) in steam-run/appimage-run by default
- Patch gstreamer to look up plugins in a different way or not canonicalize the path (but still finding gst-plugin-scanner, which is used to load plugins in a separate process).
- Give gstreamer a withPlugins kind of pattern to find plugins in the nix store

---
GitHub: https://github.com/NixOS/nixpkgs/issues/320680
