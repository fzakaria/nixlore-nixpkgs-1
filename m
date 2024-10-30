From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bambu-studio: 01.09.00.70 -> 01.09.07.52
Date: Wed, 30 Oct 2024 19:17:02 +0000
Message-ID: <348091.c2448145513@nixpkgs.nixlore.dev>
In-Reply-To: <348091@nixpkgs.nixlore.dev>
References: <348091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348091#issuecomment-2448145513
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @pinpox I've built it locally and although I'm not a bambu studio user basic functionality like slicing, exporting/importing stls and gcode, changing settings etc seems to work ok

I managed to pull it from a CI cache and run it. I only get to the loading screen and see some errors in the terminal:
```
/nix/store/0pzqrih4mv10yrd9pnp8nj8l5wdy7209-orca-slicer-2.1.1/bin/orca-slicer 
[2024-10-30 20:12:07.289284] [0x00007f0b70ba0020] [trace]   Initializing StaticPrintConfigs
add font of HarmonyOS_Sans_SC_Bold returns 1
add font of HarmonyOS_Sans_SC_Regular returns 1
add font of NanumGothic-Regular returns 1
add font of NanumGothic-Bold returns 1
/nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgvfsdbus.so: cannot open shared object file: No such file or directory
Failed to load module: /nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgvfsdbus.so
(cell_layout)' failed

...

(orca-slicer:367456): Gtk-CRITICAL **: 20:12:19.726: gtk_widget_set_size_request: assertion 'width >= -1' failed
/nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgioremote-volume-monitor.so: cannot open shared object file: No such file or directory
Failed to load module: /nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgioremote-volume-monitor.so
/nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgvfsdbus.so: cannot open shared object file: No such file or directory
Failed to load module: /nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgvfsdbus.so
/nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgioremote-volume-monitor.so: cannot open shared object file: No such file or directory
Failed to load module: /nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgioremote-volume-monitor.so

... 

/nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgvfsdbus.so: cannot open shared object file: No such file or directory
Failed to load module: /nix/store/isvpgnnhm3zqh2j2nw6r3f1704590cq0-gvfs-1.54.2/lib/gio/modules/libgvfsdbus.so
```

I'm running `orca-sclicer` but that is based on bambu-studio and uses the same code.  Maybe some runtime deps for the .so files are missing?
