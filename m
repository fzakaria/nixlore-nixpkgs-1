From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Settings button doesn't work in GSConnect extension interface (GNOME Extensions App)
Date: Tue, 10 Dec 2024 08:57:42 +0000
Message-ID: <363724.c2530860795@nixpkgs.nixlore.dev>
In-Reply-To: <363724@nixpkgs.nixlore.dev>
References: <363724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363724#issuecomment-2530860795
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I don't experience this issue, perhaps because my desktop session has an `$XDG_DATA_DIRS` that includes the correct path for this Gdk typelib?

 Here are my `$XDG_DATA_DIRS`
```
/nix/store/994xi4i3mn2212pc9z860y6fzg52yidw-shared-mime-info-2.4/share
/nix/store/lhgy3736lcxfilbqyqss4sfyvd3m27ls-gnome-shell-47.1/share
/nix/store/p5nz6gdblng41fiqqb7z88l119dc9v56-gsettings-desktop-schemas-47.1/share/gsettings-schemas/gsettings-desktop-schemas-47.1
/nix/store/jbck0ahim6cbjjzl1wmrch5inhbhkkra-gtk4-4.16.3/share/gsettings-schemas/gtk4-4.16.3
/nix/store/jm91z9firz48bka6i1lzlf4ldg3dv5iw-gnome-keyring-46.2/share/gsettings-schemas/gnome-keyring-46.2
/nix/store/jafg82h0x96756am4nl5w52v7avbqf4c-mutter-47.1/share/gsettings-schemas/mutter-47.1
/nix/store/cxpv2dcv81f1kcgk7yvb967j07ziy5b9-evolution-data-server-3.54.1/share/gsettings-schemas/evolution-data-server-3.54.1
/nix/store/myw887ziq1j5431d5zxx22c49ww0fxwz-gdm-47.0/share/gsettings-schemas/gdm-47.0
/nix/store/ahw5bb4z7cd7nm8cfr14wbk459mspvsl-gnome-clocks-47.0/share/gsettings-schemas/gnome-clocks-47.0
/nix/store/wkcrggr5f1nbnw2w4fnyvi5nm5pmnx2q-ibus-1.5.31/share/gsettings-schemas/ibus-1.5.31
/nix/store/sv8x05vbi1jhadpx73dnv3raynlcbxh4-gnome-settings-daemon-47.1/share/gsettings-schemas/gnome-settings-daemon-47.1
/nix/store/mhp5jkwqgyz0s7klvpl23x3axgvn6msm-pipewire-1.2.6/share/gsettings-schemas/pipewire-1.2.6
/nix/store/hs2xyq4s1868fcabcfnaik733lb0p50n-libgweather-4.4.4/share/gsettings-schemas/libgweather-4.4.4
/nix/store/79hcwyipm640qah964b69x1xga5i1lrz-libnma-1.10.6/share/gsettings-schemas/libnma-1.10.6
/nix/store/lhgy3736lcxfilbqyqss4sfyvd3m27ls-gnome-shell-47.1/share/gsettings-schemas/gnome-shell-47.1
/nix/store/mqxa5a0l9cfpkj6pyx861lpd1ig221pb-gnome-mimeapps/share
/nix/store/11s4ivs86p0s8idhj8cnr1sfw8s93g70-desktops/share
/home/doron/.local/share/flatpak/exports/share
/var/lib/flatpak/exports/share
/home/doron/.nix-profile/share
/nix/profile/share
/home/doron/.local/state/nix/profile/share
/etc/profiles/per-user/doron/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
/nix/store/lhgy3736lcxfilbqyqss4sfyvd3m27ls-gnome-shell-47.1/share/gsettings-schemas/gnome-shell-47.1
/nix/store/drb23knbdal3j1ha28aj4hw67c9rfm53-gnome-shell-extensions-47.1/share/gsettings-schemas/gnome-shell-extensions-47.1
/nix/store/xwc8raa4mwi6rsba9qmd86q668r0l6hc-gnome-session-47.0.1/share
/nix/store/p5nz6gdblng41fiqqb7z88l119dc9v56-gsettings-desktop-schemas-47.1/share/gsettings-schemas/gsettings-desktop-schemas-47.1
/nix/store/vbw9c3pvwli5iidik8dddgz423wr1h18-gtk+3-3.24.43/share/gsettings-schemas/gtk+3-3.24.43
/nix/store/sv8x05vbi1jhadpx73dnv3raynlcbxh4-gnome-settings-daemon-47.1/share/gsettings-schemas/gnome-settings-daemon-47.1
/nix/store/xwc8raa4mwi6rsba9qmd86q668r0l6hc-gnome-session-47.0.1/share/gsettings-schemas/gnome-session-47.0.1
/nix/store/lhgy3736lcxfilbqyqss4sfyvd3m27ls-gnome-shell-47.1/share
```
I also noticed that this `@typelibPath`:

https://github.com/NixOS/nixpkgs/blob/80643438112fae873869b4c6b74a85ac68e803c4/pkgs/desktops/gnome/extensions/gsconnect/fix-paths.patch#L14-L21

Doesn't get replaced by the `substituteAll`:

https://github.com/NixOS/nixpkgs/blob/80643438112fae873869b4c6b74a85ac68e803c4/pkgs/desktops/gnome/extensions/gsconnect/default.nix#L38-L41
