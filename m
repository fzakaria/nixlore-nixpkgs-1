From: "Naxdy" <Naxdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Harlequin fails to start with theme-related error message
Date: Fri, 13 Dec 2024 11:03:26 +0000
Message-ID: <364867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364867
X-GitHub-Login: Naxdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Harlequin fails to start with theme-related error message:
```
Traceback (most recent call last):
  File "/nix/store/dvaw51k5c8jy6znnhmv134b7l3bgvqkr-harlequin-1.25.2/bin/.harlequin-wrapped", line 9, in <module>
    sys.exit(harlequin())
             ^^^^^^^^^^^
  File "/nix/store/dvaw51k5c8jy6znnhmv134b7l3bgvqkr-harlequin-1.25.2/lib/python3.12/site-packages/harlequin/cli.py", line 414, in harlequin
    cli()
  File "/nix/store/9l7cdymnw9ck7l7hk1d7n6yc2ql3a0j0-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1157, in __call__
    return self.main(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/5l86rgi0bh4qsq9nx02yry49lmqdclb0-python3.12-rich-click-1.8.4/lib/python3.12/site-packages/rich_click/rich_command.py", line 152, in main
    rv = self.invoke(ctx)
         ^^^^^^^^^^^^^^^^
  File "/nix/store/9l7cdymnw9ck7l7hk1d7n6yc2ql3a0j0-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 1434, in invoke
    return ctx.invoke(self.callback, **ctx.params)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9l7cdymnw9ck7l7hk1d7n6yc2ql3a0j0-python3.12-click-8.1.7/lib/python3.12/site-packages/click/core.py", line 783, in invoke
    return __callback(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/9l7cdymnw9ck7l7hk1d7n6yc2ql3a0j0-python3.12-click-8.1.7/lib/python3.12/site-packages/click/decorators.py", line 33, in new_func
    return f(get_current_context(), *args, **kwargs)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/dvaw51k5c8jy6znnhmv134b7l3bgvqkr-harlequin-1.25.2/lib/python3.12/site-packages/harlequin/cli.py", line 371, in inner_cli
    tui = Harlequin(
          ^^^^^^^^^^
  File "/nix/store/dvaw51k5c8jy6znnhmv134b7l3bgvqkr-harlequin-1.25.2/lib/python3.12/site-packages/harlequin/app.py", line 206, in __init__
    self.theme = theme
    ^^^^^^^^^^
  File "/nix/store/hz7m3hlp8m2drds2m45za58vzk5pqi4y-python3.12-textual-0.86.1/lib/python3.12/site-packages/textual/reactive.py", line 336, in __set__
    self._set(obj, value)
  File "/nix/store/hz7m3hlp8m2drds2m45za58vzk5pqi4y-python3.12-textual-0.86.1/lib/python3.12/site-packages/textual/reactive.py", line 307, in _set
    value = private_validate_function(value)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/hz7m3hlp8m2drds2m45za58vzk5pqi4y-python3.12-textual-0.86.1/lib/python3.12/site-packages/textual/app.py", line 1249, in _validate_theme
    raise InvalidThemeError(message)
textual.app.InvalidThemeError: Theme 'harlequin' has not been registered. Call 'App.register_theme' before setting the 'App.theme' attribute.
```
This also happens when using any other theme name, e.g. `bw`, `default`, `lightbulb`, etc. as per https://pygments.org/styles/

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch `harlequin`

## Expected behavior

Application launches and TUI appears, without any error message.

## Notify maintainers

@pcboy

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/364867
