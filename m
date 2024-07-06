From: "CoderThomasB" <CoderThomasB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The `turtle` pkg's nautilus integration does not work on NixOS inside a nix-shell
Date: Sat, 06 Jul 2024 02:08:58 +0000
Message-ID: <319958.c2211585809@nixpkgs.nixlore.dev>
In-Reply-To: <319958@nixpkgs.nixlore.dev>
References: <319958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319958#issuecomment-2211585809
X-GitHub-Login: CoderThomasB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the really late reply, I tried adding all of `turtle`, `gnome.nautilus-python`, and `gnome.nautilus` to my `environment.systemPackages` but still nautilus doesn't load turtle.

But now, running `nautilus` shows what looks to be the relevant error message:
```
Traceback (most recent call last):
  File "/run/current-system/sw/share/nautilus-python/extensions/turtle_nautilus.py", line 22, in <module>
    from turtlevcs.turtle_plugin import TurtlePlugin
  File "/nix/store/8jdkqwjw0kz1cc0x9bdxaf5a6rkapd62-turtle-0.8/lib/python3.11/site-packages/turtlevcs/turtle_plugin.py", line 24, in <module>
    from turtlevcs.turtle_service import TurtleServiceConnector
  File "/nix/store/8jdkqwjw0kz1cc0x9bdxaf5a6rkapd62-turtle-0.8/lib/python3.11/site-packages/turtlevcs/turtle_service.py", line 22, in <module>
    import dbus
ModuleNotFoundError: No module named 'dbus'
```
There's also:
```
Traceback (most recent call last):
  File "/run/current-system/sw/share/nautilus-python/extensions/turtle_nautilus_compare.py", line 60, in get_file_items
    if self.settings.get_boolean("show-compare"):
       ^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: 'NoneType' object has no attribute 'get_boolean'
```
So, nautilus is finding and loading turtle, but the environment doesn't look like it includes the python `dbus` package, which turtle needs.
