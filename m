From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtk4 dark theme broken since upgrade to 23.11
Date: Thu, 04 Jul 2024 22:51:52 +0000
Message-ID: <274554.c2209624304@nixpkgs.nixlore.dev>
In-Reply-To: <274554@nixpkgs.nixlore.dev>
References: <274554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274554#issuecomment-2209624304
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the dbus troubleshooting command, I'll check out your config and dive deeper into this later.
```console
~ ❯ systemctl --user status xdg-desktop-portal-gtk                                                                                                                             
● xdg-desktop-portal-gtk.service - Portal service (GTK/GNOME implementation)
     Loaded: loaded (/etc/systemd/user/xdg-desktop-portal-gtk.service; linked-runtime; preset: enabled)
     Active: active (running) since Fri 2024-07-05 00:46:33 CEST; 31s ago
   Main PID: 33397 (.xdg-desktop-po)
      Tasks: 5 (limit: 38398)
     Memory: 3.5M (peak: 4.1M)
        CPU: 55ms
     CGroup: /user.slice/user-1000.slice/user@1000.service/app.slice/xdg-desktop-portal-gtk.service
             └─33397 /nix/store/3m78a12shpr516ny99gp3x3k9db7l98v-xdg-desktop-portal-gtk-1.15.1/libexec/xdg-desktop-portal-gtk

Jul 05 00:46:33 geppc systemd[1820]: Starting Portal service (GTK/GNOME implementation)...
Jul 05 00:46:33 geppc systemd[1820]: Started Portal service (GTK/GNOME implementation).

~ ❯ dbus-send --print-reply --dest=org.freedesktop.portal.Desktop /org/freedesktop/portal/desktop org.freedesktop.portal.Settings.Read "string:org.freedesktop.appearance"  "string:color-scheme"
Error org.freedesktop.DBus.Error.UnknownMethod: No such interface “org.freedesktop.portal.Settings” on object at path /org/freedesktop/portal/desktop
```
