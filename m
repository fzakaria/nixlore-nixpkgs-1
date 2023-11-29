From: "NANASHI0X74" <NANASHI0X74@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spyder IDE crashes on start
Date: Wed, 29 Nov 2023 10:18:30 +0000
Message-ID: <270899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270899
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when I install spyder with `nix shell nixpkgs#spyder` and then launch it, it throws an error with the following traceback+log:
```python-traceback
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
fromIccProfile: failed minimal tag size sanity
Traceback (most recent call last):
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/bin/..spyder-wrapped-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/start.py", line 244, in main
    mainwindow.main(options, args)
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/mainwindow.py", line 1847, in main
    mainwindow = create_window(MainWindow, app, splash, options, args)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/utils.py", line 289, in create_window
    main.setup()
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/mainwindow.py", line 752, in setup
    internal_plugins = find_internal_plugins()
                       ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/find_plugins.py", line 40, in find_internal_plugins
    mod = importlib.import_module(entry_point.module_name)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/qp5zys77biz7imbk6yy85q5pdv7qk84j-python3-3.11.6/lib/python3.11/importlib/__init__.py", line 126, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1147, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 690, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 940, in exec_module
  File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/plugins/pylint/plugin.py", line 22, in <module>
    from spyder.plugins.pylint.confpage import PylintConfigPage
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/plugins/pylint/confpage.py", line 16, in <module>
    from spyder.plugins.pylint.main_widget import (MAX_HISTORY_ENTRIES,
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/plugins/pylint/main_widget.py", line 90, in <module>
    class CategoryItem(QTreeWidgetItem):
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/plugins/pylint/main_widget.py", line 102, in CategoryItem
    'icon': ima.icon("convention")
            ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/2wic2q14skrd304510lyxdxmzv5jpldp-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/utils/icon_manager.py", line 439, in icon
    kwargs['color_disabled'] = QStylePalette.COLOR_DISABLED
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: type object 'DarkPalette' has no attribute 'COLOR_DISABLED'
```
This seems to be a manifestation of this issue: https://github.com/spyder-ide/spyder/issues/21507
where QDarkStyle needed to be updated for the reporter's IDE.

### Steps To Reproduce
Steps to reproduce the behavior:
1. launch `spyder`

### Expected behavior
spyder IDE starts

### Additional context
As mentioned, this seems to be a manifestation of  https://github.com/spyder-ide/spyder/issues/21507

### Notify maintainers
@gebner

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
(Note, I'm using flakes for my os configuration)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/store/ljg8h42v5d1s9yyqpzqcr54brn965176-source/overlays' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20231124.5a09cb4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/6h04ab83y72nm16hh9g3llgg0s296ynl-source`
```
### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270899
