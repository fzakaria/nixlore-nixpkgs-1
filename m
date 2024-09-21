From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kando: init at 1.4.0
Date: Sat, 21 Sep 2024 12:43:48 +0000
Message-ID: <337555.r2319730744@nixpkgs.nixlore.dev>
In-Reply-To: <337555@nixpkgs.nixlore.dev>
References: <337555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337555#pullrequestreview-2319730744
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried kando in my Gnome 46 and X11 vs Wayland.
As mentioned earlier after I run kando and firstly select one of its buttons, it keeps selecting one of the buttons after triggering the kando menu with Ctrl+Space. Instead of centering kando at the tip of the cursor, it has the cursor on some other button hence selecting it.

Note that this happens only on Wayland.

I do not know if it is a packaging issue or an upstream issue, but here are the output I get:

In X11:
```
Running on Linux (GNOME on x11).
Loading settings from /home/daniel/.config/kando/config.json
Loading settings from /home/daniel/.config/kando/menus.json
[41143:0921/143048.906245:ERROR:atom_cache.cc(229)] Add _NET_WM_WINDOW_TYPE_DOCK to kAtomsToCache
Kando 1.4.0 is ready.
Successfully loaded Kando's renderer process.
You are running the latest version of Kando.
```

In Wayland:
```
Running on Linux (GNOME on wayland).
Loading settings from /home/daniel/.config/kando/config.json
Loading settings from /home/daniel/.config/kando/menus.json
[60410:0921/143840.907569:ERROR:atom_cache.cc(229)] Add _NET_WM_WINDOW_TYPE_DOCK to kAtomsToCache
Kando 1.4.0 is ready.
Successfully loaded Kando's renderer process.
[60446:0921/143842.744036:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 1 times!
[60446:0921/143842.755449:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 2 times!
You are running the latest version of Kando.
[60446:0921/143844.440516:ERROR:gl_surface_presentation_helper.cc(260)] GetVSyncParametersIfAvailable() failed for 3 times!
```
I would like it working in Wayland but it has issues... I will wait for Gnome 47 to land and do a new round of testing.
