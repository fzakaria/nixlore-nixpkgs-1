From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plattenalbum: 2.2.2 -> 2.3.0
Date: Wed, 14 May 2025 13:24:30 +0000
Message-ID: <406326.c2880238133@nixpkgs.nixlore.dev>
In-Reply-To: <406326@nixpkgs.nixlore.dev>
References: <406326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406326#issuecomment-2880238133
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Traceback (most recent call last):
  File "/nix/store/vcvp9qg2i475vzvds7accbafp9iidcs7-plattenalbum-2.3.0/bin/.plattenalbum-wrapped", line 3201, in do_startup
    self._window=MainWindow(self._client, self._settings, application=self)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vcvp9qg2i475vzvds7accbafp9iidcs7-plattenalbum-2.3.0/bin/.plattenalbum-wrapped", line 2952, in __init__
    browser=Browser(self._client, self._settings)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/vcvp9qg2i475vzvds7accbafp9iidcs7-plattenalbum-2.3.0/bin/.plattenalbum-wrapped", line 1829, in __init__
    self._search_view=SearchView(client)
                      ^^^^^^^^^^^^^^^^^^
  File "/nix/store/vcvp9qg2i475vzvds7accbafp9iidcs7-plattenalbum-2.3.0/bin/.plattenalbum-wrapped", line 1461, in __init__
    self._artist_list=Gtk.ListBox(selection_mode=Gtk.SelectionMode.NONE, tab_behavior=Gtk.ListTabBehavior.ITEM, valign=Gtk.Align.START)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
TypeError: gobject `GtkListBox' doesn't support property `tab_behavior'
```

This version requires respective GTK4 and libadwaita bumps to work. I've got a related commit working with something like [this](https://github.com/NixOS/nixpkgs/commit/257cdcd31f9fdce738e0365da2a1c108e8cad43a). Although, I guess any GTK bumps should be postponed until 25.05 release.
