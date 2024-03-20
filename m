From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.6 -> 5.2.0, drop legacy builder
Date: Wed, 20 Mar 2024 08:50:16 +0000
Message-ID: <291646.c2009053808@nixpkgs.nixlore.dev>
In-Reply-To: <291646@nixpkgs.nixlore.dev>
References: <291646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291646#issuecomment-2009053808
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

builds fine now, but shows an error when starting up:
![image](https://github.com/NixOS/nixpkgs/assets/1719781/41165863-4b69-43fc-81a0-0bc3e6f41125)
```
(gramps:61296): Gtk-WARNING **: 09:47:42.842: Locale not supported by C library.
        Using the fallback 'C' locale.
Gdk-Message: 09:47:43.341: Unable to load hand2 from the cursor theme
2024-03-20 09:47:43.343: ERROR: grampsapp.py: line 188: Unhandled exception
Traceback (most recent call last):
  File "/nix/store/znpq183jdi4gfh7mvh2d68pr0gsfv645-gramps-5.2.0/lib/python3.11/site-packages/gramps/gui/grampsgui.py", line 768, in do_activate
    Gramps(self.argparser, self)
  File "/nix/store/znpq183jdi4gfh7mvh2d68pr0gsfv645-gramps-5.2.0/lib/python3.11/site-packages/gramps/gui/grampsgui.py", line 564, in __init__
    from .viewmanager import ViewManager
  File "/nix/store/znpq183jdi4gfh7mvh2d68pr0gsfv645-gramps-5.2.0/lib/python3.11/site-packages/gramps/gui/viewmanager.py", line 76, in <module>
    from .plug import PluginWindows, ReportPluginDialog, ToolPluginDialog
ImportError: cannot import name 'PluginWindows' from 'gramps.gui.plug' (/nix/store/znpq183jdi4gfh7mvh2d68pr0gsfv645-gramps-5.2.0/lib/python3.11/site-packages/gramps/gui/plug/__init__.py)

Gdk-Message: 09:48:12.363: Error flushing display: Broken pipe
```
I don't know much about gramps, let me know if I'm testing it wrong.
