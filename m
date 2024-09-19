From: "ahydronous" <ahydronous@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: In package `libfprint-2-tod1-broadcom`, `update-fw.py` is broken due to `glib` > `gobject-introspection` breaking change
Date: Thu, 19 Sep 2024 22:04:41 +0000
Message-ID: <343134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/343134
X-GitHub-Login: ahydronous
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The script `update-fw.py` errors out with
```
Traceback (most recent call last):
  File "/home/Username/Downloads/libfprint-2-tod1-broadcom/./debian/update-fw.py", line 3, in <module>
    from gi.repository import GLib, Gio
ModuleNotFoundError: No module named 'gi'
```
This is also visible in `journalctl -u fprintd`
```
sep 19 11:55:11 mylaptop fprintd[11789]: FwUpgradeError. Check Firmware Files or CID used or Hardware etc.
```
Installing `glib` , the error becomes
```
Traceback (most recent call last):
  File "/home/Username/Downloads/libfprint-2-tod1-broadcom/./debian/update-fw.py", line 3, in <module>
    from gi.repository import GLib, Gio
  File "/nix/store/4gw93n1msss5jgfpjlhv2nrcpwqj51nr-python3-3.12.5-env/lib/python3.12/site-packages/gi/importer.py", line 133, in create_module
    raise ImportError('cannot import name %s, '
ImportError: cannot import name GLib, introspection typelib not found
```
Found this issue, followed its example: https://github.com/NixOS/nixpkgs/issues/310205
(the problem is also refered to [here](https://discourse.nixos.org/t/python-glib-introspection-fails/47391) , its apparently been since 24.05)
Installed `gobject-introspection`, `wrapGAppsHook3` and `python3Packages.wrapPython` to my `systemPackages`, still the same error.

### Notify maintainers
@pitkling

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/343134
