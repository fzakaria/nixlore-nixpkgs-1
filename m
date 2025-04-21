From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: coolercontrol: Missing gtk dependency
Date: Mon, 21 Apr 2025 20:18:32 +0000
Message-ID: <400268.c2819422876@nixpkgs.nixlore.dev>
In-Reply-To: <400268@nixpkgs.nixlore.dev>
References: <400268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/400268#issuecomment-2819422876
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `Gtk-Message: 23:36:16.450: Failed to load module "appmenu-gtk-module": 'gtk_module_display_init': /run/current-system/sw/lib/gtk-3.0/modules/libcolorreload-gtk-module.so: undefined symbol: gtk_module_display_init`

```
↪ nix-locate --top-level 'libcolorreload-gtk-module.so'
libsForQt5.kde-gtk-config.out                    69,968 x /nix/store/7s8h5r24d9fxvqhj1xp2rirrzlsx47ma-kde-gtk-config-5.27.11/lib/gtk-3.0/modules/libcolorreload-gtk-module.so
kdePackages.kde-gtk-config.debug                      0 s /nix/store/n417rh2axjfwcnwrl9k3r35n0gy5kwlf-kde-gtk-config-6.3.4-debug/lib/debug/libcolorreload-gtk-module.so
kdePackages.kde-gtk-config.out                   70,072 x /nix/store/rjpp2hvkf7ni3r81w2h30gj0dlfc33nk-kde-gtk-config-6.3.4/lib/gtk-3.0/modules/libcolorreload-gtk-module.so
```

Seems to be a Plasma thing. But I think you might run into that error with most other GTK apps as well, from what I can find online? Not sure if this is the actual error, or just something unimportant failing in the background.

So, I don't have a working machine right now that can properly test coolercontrol, but I tried to hack together a VM test on current `master`.

In the VM test, it *launches* under Plasma6 Wayland, but it looks fairly broken:
![Image](https://github.com/user-attachments/assets/92e3a6b2-b6fc-4412-98e1-88e583d206b7)

But it *does* look fine if I launch it from the terminal as an X11 app with `env WAYLAND_DISPLAY= coolercontrol`:
![Image](https://github.com/user-attachments/assets/4f600d62-1b43-4995-ae24-ec221298f026)

Could you check if launching it like that makes any difference in your situation?
