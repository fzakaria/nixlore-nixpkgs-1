From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: inkscape: TexText fail to detect GUI library
Date: Tue, 09 Sep 2025 11:06:04 +0000
Message-ID: <384042.c3270186483@nixpkgs.nixlore.dev>
In-Reply-To: <384042@nixpkgs.nixlore.dev>
References: <384042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/384042#issuecomment-3270186483
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is the requirements checker isn't detecting GTK3. It tries to detect it with a small script. However, executing this script manually as:

```
$ nix-shell -p gtk3 gobject-introspection "python3.withPackages(p: [ p.pygobject3 ])" --run python
>>> import gi
>>> gi.require_version('Gtk', '3.0');
>>> from gi.repository import Gtk, Gdk GdkPixbuf
```

... seems fine. So somehow some of the dependencies aren't made available to the requirements checker script correctly.
