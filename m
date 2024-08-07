From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman: blueman-manager fails to activate via D-BUS
Date: Wed, 07 Aug 2024 20:26:40 +0000
Message-ID: <315173.c2274289399@nixpkgs.nixlore.dev>
In-Reply-To: <315173@nixpkgs.nixlore.dev>
References: <315173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315173#issuecomment-2274289399
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slightly different errors in the journal for me:
```
Aug 07 13:17:56 flow dbus-daemon[1884]: [session uid=1000 pid=1884] Activating via systemd: service name='org.blueman.Manager' unit='blueman-manager.service' requested by ':1.20' (uid=1000 pid=1873 comm="/nix/store/pfv4raslwhi3101k342752v65zxkwrxq-python" label="kernel")
Aug 07 13:17:56 flow systemd[1841]: Starting Bluetooth Manager...
Aug 07 13:17:56 flow dbus-daemon[1884]: [session uid=1000 pid=1884] Successfully activated service 'org.blueman.Manager'
Aug 07 13:17:56 flow systemd[1841]: Started Bluetooth Manager.
Aug 07 13:18:21 flow blueman-tray[2246]: Traceback (most recent call last):
Aug 07 13:18:21 flow blueman-tray[2246]:   File "/nix/store/969y31x2b218wy4ldc8zmp3lmfi1czfs-blueman-2.4.1/lib/python3.11/site-packages/blueman/main/indicators/GtkStatusIcon.py", line 64, in <lambda>
Aug 07 13:18:21 flow blueman-tray[2246]:     self.indicator.connect('activate', lambda _status_icon: tray.activate_status_icon())
Aug 07 13:18:21 flow blueman-tray[2246]:                                                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 07 13:18:21 flow blueman-tray[2246]:   File "/nix/store/969y31x2b218wy4ldc8zmp3lmfi1czfs-blueman-2.4.1/lib/python3.11/site-packages/blueman/main/Tray.py", line 65, in activate_status_icon
Aug 07 13:18:21 flow blueman-tray[2246]:     AppletService().Activate()
Aug 07 13:18:21 flow blueman-tray[2246]:   File "/nix/store/4bkc91biqigm1rdyk3dhbhq0fxlpcgas-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/overrides/Gio.py", line 349, in __call__
Aug 07 13:18:21 flow blueman-tray[2246]:     result = self.dbus_proxy.call_sync(self.method_name, arg_variant,
Aug 07 13:18:21 flow blueman-tray[2246]:              ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Aug 07 13:18:21 flow blueman-tray[2246]: gi.repository.GLib.GError: g-io-error-quark: Timeout was reached (24)
Aug 07 13:18:21 flow blueman-applet[1873]: blueman-applet 13.18.21 ERROR    DBusProxies:62 activate  : Call to org.blueman.Manager failed
Aug 07 13:18:21 flow blueman-applet[1873]: Traceback (most recent call last):
Aug 07 13:18:21 flow blueman-applet[1873]:   File "/nix/store/969y31x2b218wy4ldc8zmp3lmfi1czfs-blueman-2.4.1/lib/python3.11/site-packages/blueman/main/DBusProxies.py", line 57, in activate
Aug 07 13:18:21 flow blueman-applet[1873]:     self.call_sync("Activate", param, Gio.DBusCallFlags.NONE, -1, None)
Aug 07 13:18:21 flow blueman-applet[1873]: gi.repository.GLib.GError: g-io-error-quark: Timeout was reached (24)
```
