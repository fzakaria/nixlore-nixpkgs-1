From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blueman: blueman-manager fails to activate via D-BUS
Date: Mon, 27 May 2024 19:41:52 +0000
Message-ID: <315173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315173
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

blueman used to work out perfectly fine (though I miss the tray icon for some reason):
```
May 27 21:21:21 laptop blueman-applet[2232]: blueman-applet 21.21.21 ERROR    DBusProxies:62 activate  : Call to org.blueman.Manager failed
May 27 21:21:21 laptop blueman-applet[2232]: Traceback (most recent call last):
May 27 21:21:21 laptop blueman-applet[2232]:   File "/nix/store/3q6vwm5b9y5iqkm5wps7iw38h988aj50-blueman-2.4.1/lib/python3.11/site-packages/blueman/main/DBusProxies.py", line 57, in activate
May 27 21:21:21 laptop blueman-applet[2232]:     self.call_sync("Activate", param, Gio.DBusCallFlags.NONE, -1, None)
May 27 21:21:21 laptop blueman-applet[2232]: gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.blueman.Manager was not provi>
May 27 21:21:21 laptop .waybar-wrapped[2231]: [207B blob data]
```
### Steps To Reproduce
Steps to reproduce the behavior: I've got this in my nixos configuration
```
  services.blueman-applet.enable = true;
   hardware.bluetooth = {
      enable = true;
      powerOnBoot = true;
      # hsphfpd.enable = false; # conflicts with pipewire
    };

```
### Expected behavior
Be able to use the tray icon to connect my headset.

### Screenshots
If applicable, add screenshots to help explain your problem.
![image](https://github.com/NixOS/nixpkgs/assets/886074/280a0804-67ea-4000-a204-b1faebd94960)

### COntext
I suspect it sopped working after the dbus backend switch but I haven't checked. I am not familiar enough with dbus to preoperly diagnose.

### Notify maintainers
@abbradar

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nixos-unstable
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315173
