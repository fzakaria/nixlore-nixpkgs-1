From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: activitywatch: newer xlib dependency causing process to fail
Date: Fri, 26 Dec 2025 04:05:39 +0000
Message-ID: <395872.c3692041637@nixpkgs.nixlore.dev>
In-Reply-To: <395872@nixpkgs.nixlore.dev>
References: <395872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395872#issuecomment-3692041637
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My log is full of this, so I don't think this is stale... will try the overlay.
```
Dec 25 22:50:10 maxsun aw-qt[1074815]: 2025-12-25 22:50:10 [WARNING]: Code made an unclear branch  (aw_watcher_window.xlib:121)
```
Full logs
```
Dec 25 22:50:10 maxsun aw-qt[1074815]: 2025-12-25 22:50:10 [WARNING]: Code made an unclear branch  (aw_watcher_window.xlib:121)
Dec 25 22:50:10 maxsun aw-qt[1074815]: 2025-12-25 22:50:10 [WARNING]: Code made an unclear branch  (aw_watcher_window.xlib:121)
Dec 25 22:50:10 maxsun aw-qt[1074815]: 2025-12-25 22:50:10 [WARNING]: I don't think this case will ever happen, but not sure so leaving this message here just in case.  (aw_watcher_window.xlib:82)
Dec 25 22:50:10 maxsun aw-qt[1074815]: 2025-12-25 22:50:10 [ERROR]: Exception thrown while trying to get active window  (aw_watcher_window.main:133)
Dec 25 22:50:10 maxsun aw-qt[1074815]: Traceback (most recent call last):
Dec 25 22:50:10 maxsun aw-qt[1074815]:   File "/nix/store/r3lhk6plhhxfgvsln29b5vilk4iahvg3-aw-watcher-window-0.13.2/lib/python3.13/site-packages/aw_watcher_window/main.py", line 115, in heartbeat_loop
Dec 25 22:50:10 maxsun aw-qt[1074815]:     current_window = get_current_window(strategy)
Dec 25 22:50:10 maxsun aw-qt[1074815]:   File "/nix/store/r3lhk6plhhxfgvsln29b5vilk4iahvg3-aw-watcher-window-0.13.2/lib/python3.13/site-packages/aw_watcher_window/lib.py", line 64, in get_current_window
Dec 25 22:50:10 maxsun aw-qt[1074815]:     return get_current_window_linux()
Dec 25 22:50:10 maxsun aw-qt[1074815]:   File "/nix/store/r3lhk6plhhxfgvsln29b5vilk4iahvg3-aw-watcher-window-0.13.2/lib/python3.13/site-packages/aw_watcher_window/lib.py", line 17, in get_current_window_linux
Dec 25 22:50:10 maxsun aw-qt[1074815]:     name = xlib.get_window_name(window)
Dec 25 22:50:10 maxsun aw-qt[1074815]:   File "/nix/store/r3lhk6plhhxfgvsln29b5vilk4iahvg3-aw-watcher-window-0.13.2/lib/python3.13/site-packages/aw_watcher_window/xlib.py", line 85, in get_window_name
Dec 25 22:50:10 maxsun aw-qt[1074815]:     return r.decode("latin1")  # WM_NAME with type=STRING.
Dec 25 22:50:10 maxsun aw-qt[1074815]:            ^^^^^^^^
Dec 25 22:50:10 maxsun aw-qt[1074815]: AttributeError: 'NoneType' object has no attribute 'decode'
Dec 25 22:50:11 maxsun aw-tauri[1075397]: 2025-12-25 22:50:11 [WARNING]: Code made an unclear branch  (aw_watcher_window.xlib:121)
Dec 25 22:50:11 maxsun aw-tauri[1075397]: 2025-12-25 22:50:11 [WARNING]: Code made an unclear branch  (aw_watcher_window.xlib:121)
Dec 25 22:50:11 maxsun aw-tauri[1075397]: 2025-12-25 22:50:11 [WARNING]: I don't think this case will ever happen, but not sure so leaving this message here just in case.  (aw_watcher_window.xlib:82)
Dec 25 22:50:11 maxsun aw-tauri[1075397]: 2025-12-25 22:50:11 [ERROR]: Exception thrown while trying to get active window  (aw_watcher_window.main:133)
Dec 25 22:50:11 maxsun aw-tauri[1075397]: Traceback (most recent call last):
Dec 25 22:50:11 maxsun aw-tauri[1075397]:   File "/nix/store/r3lhk6plhhxfgvsln29b5vilk4iahvg3-aw-watcher-window-0.13.2/lib/python3.13/site-packages/aw_watcher_window/main.py", line 115, in heartbeat_loop
Dec 25 22:50:11 maxsun aw-tauri[1075397]:     current_window = get_current_window(strategy)
Dec 25 22:50:11 maxsun aw-tauri[1075397]:   File "/nix/store/r3lhk6plhhxfgvsln29b5vilk4iahvg3-aw-watcher-window-0.13.2/lib/python3.13/site-packages/aw_watcher_window/lib.py", line 64, in get_current_window
Dec 25 22:50:11 maxsun aw-tauri[1075397]:     return get_current_window_linux()
Dec 25 22:50:11 maxsun aw-tauri[1075397]:   File "/nix/store/r3lhk6plhhxfgvsln29b5vilk4iahvg3-aw-watcher-window-0.13.2/lib/python3.13/site-packages/aw_watcher_window/lib.py", line 17, in get_current_window_linux
Dec 25 22:50:11 maxsun aw-tauri[1075397]:     name = xlib.get_window_name(window)
Dec 25 22:50:11 maxsun aw-tauri[1075397]:   File "/nix/store/r3lhk6plhhxfgvsln29b5vilk4iahvg3-aw-watcher-window-0.13.2/lib/python3.13/site-packages/aw_watcher_window/xlib.py", line 85, in get_window_name
Dec 25 22:50:11 maxsun aw-tauri[1075397]:     return r.decode("latin1")  # WM_NAME with type=STRING.
Dec 25 22:50:11 maxsun aw-tauri[1075397]:            ^^^^^^^^
Dec 25 22:50:11 maxsun aw-tauri[1075397]: AttributeError: 'NoneType' object has no attribute 'decode'
```
