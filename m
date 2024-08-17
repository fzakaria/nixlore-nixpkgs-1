From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] _86Box: darwin support, add maintainer, derivation cleanup (`with lib;` and RFC format)
Date: Sat, 17 Aug 2024 14:50:39 +0000
Message-ID: <335384.rc1720787730@nixpkgs.nixlore.dev>
In-Reply-To: <335384.rc1720785828@nixpkgs.nixlore.dev>
References: <335384@nixpkgs.nixlore.dev> <335384.rc1720785828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335384#discussion_r1720787730
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/darwin.patch b/pkgs/applications/emulators/86box/darwin.patch
> @@ -0,0 +1,15 @@
> [...]
> +@@ -673,6 +673,10 @@ plat_init_rom_paths(void)
> +         rom_add_path(QDir(path).filePath("86Box/roms").toUtf8().constData());
> + #endif
> +     }
> ++
> ++    #ifdef __APPLE__
> ++    rom_add_path("@out@/share/86Box/roms/");
> ++    #endif

Well, there are definitely multiple paths where it will pick up ROMs. I usually use `$HOME/.local/share/86Box/roms` on Linux. There's a similar path that works on macOS.

With the current version of 86Box in Nixpkgs here's what I get:

```
# ROM path: /home/john/roms/
# ROM path: /nix/store/g8cf2cf325syqr4x1x20nvy5l6m5p2kz-86Box-4.1.1/bin/roms/
# ROM path: /home/john/.local/share/86Box/roms/
# ROM path: /nix/store/g8cf2cf325syqr4x1x20nvy5l6m5p2kz-86Box-4.1.1/share/86Box/roms/
# ROM path: /nix/store/a5hnl6sd549nkf43bmaqrdv7jfrjxpgp-jack2-1.9.22/share/86Box/roms/
# ROM path: /nix/store/cdd5bl9ppb46hjlz6xbpda62cgax1rl0-fontconfig-2.15.0-lib/share/86Box/roms/
# ROM path: /nix/store/lw6pxp6px4s8cz85y8jbcnfciy6xdmay-glib-2.80.3/share/86Box/roms/
# ROM path: /nix/store/kpicyzzxir2hr4j4ng94wywlsraz4k8p-gettext-0.21.1/share/86Box/roms/
# ROM path: /nix/store/wbqwrp6gpf31acmdchik5lsj8zdw2z24-dbus-1.14.10/share/86Box/roms/
# ROM path: /nix/store/47dydaswaznnmgxav1wknxhfsghhp2ai-desktops/share/86Box/roms/
# ROM path: /home/john/.local/share/flatpak/exports/share/86Box/roms/
# ROM path: /var/lib/flatpak/exports/share/86Box/roms/
# ROM path: /home/john/.nix-profile/share/86Box/roms/
# ROM path: /nix/profile/share/86Box/roms/
# ROM path: /home/john/.local/state/nix/profile/share/86Box/roms/
# ROM path: /etc/profiles/per-user/john/share/86Box/roms/
# ROM path: /nix/var/nix/profiles/default/share/86Box/roms/
# ROM path: /run/current-system/sw/share/86Box/roms/
```

So, for one reason or another, it _does_ indeed pick up `/nix/store/g8cf2cf325syqr4x1x20nvy5l6m5p2kz-86Box-4.1.1/share/86Box/roms/` on Linux. ~~I mean, it kind of seems like it's not a terribly useful path (you have to patch the derivation to put ROMs there anyway?) but it's there.~~ Right--we already do that because we have the `-with-roms` derivation. Makes sense.
