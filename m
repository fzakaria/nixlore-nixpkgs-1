From: "f0rdprefect" <f0rdprefect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hamster gui only works if adwaita-icon-theme is installed (to the system
Date: Fri, 27 Dec 2024 15:47:17 +0000
Message-ID: <368567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368567
X-GitHub-Login: f0rdprefect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

``programs.hamster.enable=true`` on a system which does not have adwaita-icon-theme installed systemwide leads to an error not being able to load icons
```
Traceback (most recent call last):
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/bin/..hamster-wrapped-wrapped", line 150, in on_activate_window
    self._open_window(action.get_name(), data)
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/bin/..hamster-wrapped-wrapped", line 185, in _open_window
    self.overview_controller = Overview()
                               ^^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/overview.py", line 451, in __init__
    self.fact_tree = FactTree()
                     ^^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/widgets/facttree.py", line 312, in __init__
    self.action_row = ActionRow()
                      ^^^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/widgets/facttree.py", line 41, in __init__
    self.restart = graphics.Icon("view-refresh-symbolic", size=18,
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/lib/graphics.py", line 1439, in __init__
    self.size = size
    ^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/lib/graphics.py", line 1445, in __setattr__
    self.image_data = self.theme.load_icon(self.name, self.size, 0)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: gtk-icon-theme-error-quark: Icon 'view-refresh-symbolic' not present in theme Adwaita (0)
Traceback (most recent call last):
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/bin/..hamster-wrapped-wrapped", line 150, in on_activate_window
    self._open_window(action.get_name(), data)
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/bin/..hamster-wrapped-wrapped", line 185, in _open_window
    self.overview_controller = Overview()
                               ^^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/overview.py", line 451, in __init__
    self.fact_tree = FactTree()
                     ^^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/widgets/facttree.py", line 312, in __init__
    self.action_row = ActionRow()
                      ^^^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/widgets/facttree.py", line 41, in __init__
    self.restart = graphics.Icon("view-refresh-symbolic", size=18,
                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/lib/graphics.py", line 1439, in __init__
    self.size = size
    ^^^^^^^^^
  File "/nix/store/8vrn0rjdnqhv9mrj4jpahpcr45jkw5mb-hamster-3.0.3/lib/python3.12/site-packages/hamster/lib/graphics.py", line 1445, in __setattr__
    self.image_data = self.theme.load_icon(self.name, self.size, 0)
                      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: gtk-icon-theme-error-quark: Icon 'view-refresh-symbolic' not present in theme Adwaita (0)

```


Steps to reproduce the behavior:

1. ``programs.hamster.enable=true``
2. make sure adwaita-icon-theme is not installed system wide
3. run ``hamster``

## Expected behavior

necessary dependencies to run hamster inside derivation

## Notify maintainers

@fabianhauser 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368567
