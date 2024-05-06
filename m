From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-dispatcher: fix runtime failure on startup
Date: Mon, 06 May 2024 23:02:10 +0000
Message-ID: <309315.c2097068760@nixpkgs.nixlore.dev>
In-Reply-To: <309315@nixpkgs.nixlore.dev>
References: <309315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309315#issuecomment-2097068760
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reliably reproduce the error:
```bash
$ nix run github:nixos/nixpkgs?ref=master#networkd-dispatcher
Traceback (most recent call last):
  File "/nix/store/8ljg9dciq5siq63lv5bcsxcyh37wcgxk-networkd-dispatcher-2.2.4/bin/.networkd-dispatcher-wrapped", line 549, in <module>
    init()
  File "/nix/store/8ljg9dciq5siq63lv5bcsxcyh37wcgxk-networkd-dispatcher-2.2.4/bin/.networkd-dispatcher-wrapped", line 546, in init
    main()
  File "/nix/store/8ljg9dciq5siq63lv5bcsxcyh37wcgxk-networkd-dispatcher-2.2.4/bin/.networkd-dispatcher-wrapped", line 537, in main
    mainloop = glib.MainLoop()
               ^^^^^^^^^^^^^
  File "/nix/store/40cddha2iiqzbqd6dpal3rlrgvb4p0yc-python3.11-pygobject-3.48.2/lib/python3.11/site-packages/gi/__init__.py", line 65, in __getattr__
    raise AttributeError(_static_binding_error)
AttributeError: When using gi.repository you must not import static modules like "gobject". Please change all occurrences of "import gobject" to "from gi.repository import GObject". See: https://bugzilla.gnome.org/show_bug.cgi?id=709183
```
