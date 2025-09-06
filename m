From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sat, 06 Sep 2025 01:20:50 +0000
Message-ID: <371556.c3260168455@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-3260168455
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The crashing with `GDK_BACKEND=wayland` and blank freezing with `GDK_BACKEND=x11` is nvidia related, as when testing from my hybrid Intel iGPU and Nvidia GPU laptop, it opens from the iGPU, but fails when using `nvidia-offload`:

```
~/g/N/n/p/b/w/wifiman (pkg-wifiman-3)> GDK_BACKEND=wayland RUST_BACKTRACE=1 RUST_LOG=debug wifiman-desktop
pci id for fd 22: 10de:139b, driver (null)
pci id for fd 24: 10de:139b, driver (null)
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 1824x1150 at position (0, 0)
pci id for fd 24: 10de:139b, driver (null)
pci id for fd 25: 10de:139b, driver (null)

~/g/N/n/p/b/w/wifiman (pkg-wifiman-3)> GDK_BACKEND=x11 RUST_BACKTRACE=1 RUST_LOG=debug wifiman-desktop
pci id for fd 19: 10de:139b, driver (null)
pci id for fd 22: 10de:139b, driver (null)
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 1876x1249 at position (0, 0)
pci id for fd 21: 10de:139b, driver (null)
pci id for fd 22: 10de:139b, driver (null)
```

```
~/g/N/n/p/b/w/wifiman (pkg-wifiman-3)> GDK_BACKEND=wayland RUST_BACKTRACE=1 RUST_LOG=debug nvidia-offload wifiman-desktop
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 1720x1051 at position (1, 28)
Gdk-Message: 19:54:48.027: Error 71 (Protocol error) dispatching to Wayland display.

~/g/N/n/p/b/w/wifiman (pkg-wifiman-3) [1]> GDK_BACKEND=x11 RUST_BACKTRACE=1 RUST_LOG=debug nvidia-offload wifiman-desktop
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 1772x1150 at position (0, 0)
Failed to create GBM buffer of size 1772x1051: Invalid argument
~/g/N/n/p/b/w/wifiman (pkg-wifiman-3)>
```

Also added `xdg-utils` and `qt6.qttools` to `buildInputs` to avoid these two `command not found` stdout statements:

- 38a564c9a62ded2aa154716b3b1016bd03d4ef59

````diff
pci id for fd 23: 10de:139b, driver (null)
pci id for fd 24: 10de:139b, driver (null)
+...: line ???: xdg-mime: command not found
+/run/current-system/sw/bin/xdg-mime: line 863: qtpaths: command not found
Registering deep link
Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 1918x1051 at position (1, 28)
pci id for fd 24: 10de:139b, driver (null)
pci id for fd 25: 10de:139b, driver (null)
...
