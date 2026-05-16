From: "lnk3" <lnk3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wifiman: init at 1.2.8
Date: Sat, 16 May 2026 11:06:45 +0000
Message-ID: <371556.c4466658926@nixpkgs.nixlore.dev>
In-Reply-To: <371556@nixpkgs.nixlore.dev>
References: <371556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371556#issuecomment-4466658926
X-GitHub-Login: lnk3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeverBehave with "leaked a full setup" do you mean that you had environment variables set on your setup which should be there in the derivation, and now GApps hook adds them, right?

It doesn't work anyway, I still see the white page with:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-build -A wifiman
/nix/store/kbc03k1ldxza7mqvfji4knvbydj1y0zr-wifiman-1.2.8

$ sudo ./result/bin/wifiman-desktopd
# prints nothing but is working

$ pgrep wifiman -a; echo; ./result/bin/wifiman-desktop
949360 /var/lib/wifiman/wifiman-desktopd

Initializing tray
Found window_stats.json, loading window statistics
Setting window size to 2532x1412 at position (1280, 355)

(wifiman-desktop:949567): Gtk-CRITICAL **: 12:45:55.562: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(wifiman-desktop:949567): Gtk-CRITICAL **: 12:45:55.562: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(wifiman-desktop:949567): Gtk-CRITICAL **: 12:45:55.888: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed

(wifiman-desktop:949567): Gtk-CRITICAL **: 12:45:58.028: gtk_widget_get_scale_factor: assertion 'GTK_IS_WIDGET (widget)' failed
```
