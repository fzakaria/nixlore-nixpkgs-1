From: "nakoo" <nakoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: waybar
Date: Thu, 26 Sep 2024 11:50:11 +0000
Message-ID: <344630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344630
X-GitHub-Login: nakoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *waybar*

### Build log
```
[121/229] Compiling C++ object waybar.p/src_modules_hyprland_workspace.cpp.o
[122/229] Compiling C++ object waybar.p/src_modules_hyprland_windowcreationpayload.cpp.o
[123/229] Compiling C++ object waybar.p/src_modules_hyprland_workspaces.cpp.o
[124/229] Compiling C++ object waybar.p/src_modules_niri_backend.cpp.o
[125/229] Compiling C++ object waybar.p/src_modules_niri_language.cpp.o
[126/229] Compiling C++ object waybar.p/src_modules_niri_window.cpp.o
[127/229] Compiling C++ object waybar.p/src_modules_niri_workspaces.cpp.o
[128/229] Compiling C++ object waybar.p/src_modules_gamemode.cpp.o
[129/229] Compiling C++ object waybar.p/src_modules_network.cpp.o
[130/229] Compiling C++ object waybar.p/src_modules_inhibitor.cpp.o
[131/229] Compiling C++ object waybar.p/src_modules_upower.cpp.o
[132/229] Compiling C++ object waybar.p/src_modules_privacy_privacy_item.cpp.o
[133/229] Compiling C++ object waybar.p/src_modules_privacy_privacy.cpp.o
[134/229] Compiling C++ object waybar.p/src_util_pipewire_privacy_node_info.cpp.o
[135/229] Compiling C++ object waybar.p/src_util_pipewire_pipewire_backend.cpp.o
[136/229] Compiling C++ object waybar.p/src_modules_pulseaudio.cpp.o
[137/229] Compiling C++ object waybar.p/src_modules_mpris_mpris.cpp.o
[138/229] Compiling C++ object waybar.p/src_modules_pulseaudio_slider.cpp.o
[139/229] Compiling C++ object waybar.p/src_util_audio_backend.cpp.o
[140/229] Compiling C++ object waybar.p/src_modules_jack.cpp.o
[141/229] Compiling C++ object waybar.p/src_modules_wireplumber.cpp.o
In file included from /nix/store/sqn07k3j0mkkfi8hymf8n9vxn2gavr93-wireplumber-0.5.6-dev/include/wireplumber-0.5/wp/wp.h:25,
                 from ../include/modules/wireplumber.hpp:4,
                 from ../src/modules/wireplumber.cpp:1:
/nix/store/sqn07k3j0mkkfi8hymf8n9vxn2gavr93-wireplumber-0.5.6-dev/include/wireplumber-0.5/wp/log.h: In function 'gboolean wp_log_topic_is_enabled(WpLogTopic*, GLogLevelFlags)':
/nix/store/sqn07k3j0mkkfi8hymf8n9vxn2gavr93-wireplumber-0.5.6-dev/include/wireplumber-0.5/wp/log.h:112:24: warning: bitwise operation between different enumeration types 'WpLogTopicFlags' and 'GLogLevelFlags' is deprecated [-Wdeprecated-enum-enum-conversion]
  112 |   return (topic->flags & log_level & WP_LOG_TOPIC_LEVEL_MASK) != 0;
      |           ~~~~~~~~~~~~~^~~~~~~~~~~
[142/229] Compiling C++ object waybar.p/src_modules_sni_tray.cpp.o
[143/229] Compiling C++ object waybar.p/src_modules_sni_watcher.cpp.o
[144/229] Compiling C++ object waybar.p/src_modules_sni_host.cpp.o
[145/229] Compiling C++ object waybar.p/src_modules_sni_item.cpp.o
[146/229] Compiling C++ object waybar.p/src_modules_backlight.cpp.o
[147/229] Compiling C++ object waybar.p/src_modules_backlight_slider.cpp.o
[148/229] Compiling C++ object waybar.p/src_util_backlight_backend.cpp.o
[149/229] Compiling C++ object waybar.p/src_modules_keyboard_state.cpp.o
[150/229] Compiling C++ object waybar.p/src_modules_mpd_mpd.cpp.o
[151/229] Compiling C++ object waybar.p/src_modules_mpd_state.cpp.o
[152/229] Compiling C++ object waybar.p/src_util_rfkill.cpp.o
[153/229] Compiling C++ object waybar.p/src_modules_sndio.cpp.o
[154/229] Compiling C++ object waybar.p/src_modules_wlr_workspace_manager.cpp.o
[155/229] Compiling C++ object waybar.p/src_modules_wlr_workspace_manager_binding.cpp.o
[156/229] Compiling C++ object waybar.p/src_modules_clock.cpp.o
[157/229] Compiling C++ object test/waybar_test.p/main.cpp.o
[158/229] Compiling C++ object waybar.p/src_modules_cava.cpp.o
[159/229] Compiling C++ object test/waybar_test.p/config.cpp.o
[160/229] Compiling C++ object test/utils/utils_test.p/.._main.cpp.o
[161/229] Compiling C++ object test/waybar_test.p/.._src_config.cpp.o
[162/229] Compiling C++ object test/utils/utils_test.p/.._config.cpp.o
```
### Additional context

hydra also failed with recent build:
https://hydra.nixos.org/build/273931538

### Notify maintainers

@FlorianFranzen
@lovesegfault
@minijackson
@rodrgz
@synthetica
@khaneliman

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
~ % nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32-hardened1, NixOS, 24.11 (Vicuna), 24.11.20240921.9357f4f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.0
System type: x86_64-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/cfl6rqw64ndbh2m0qapg410jf4xmycia-lix-2.91.0/share`
 - channels(root): `""`
 - channels(user): `""`
 - nixpkgs: `/nix/store/y6205wq8hxvpqvl8l9d1n9xah01kg0lq-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/344630
