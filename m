From: "4nd1m4n" <4nd1m4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not start spyder on nixos 23.11: 'DarkPalette' has no attribute 'COLOR_DISABLED'
Date: Mon, 18 Dec 2023 03:38:10 +0000
Message-ID: <275118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275118
X-GitHub-Login: 4nd1m4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I added 'spyder' as package to my nixos configuration.nix and after updating and starting spyder via the terminal i get the folowing error:
```
$ spyder                                                                             ─╯
fromIccProfile: failed minimal tag size sanity
Traceback (most recent call last):
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/bin/..spyder-wrapped-wrapped", line 9, in <module>
    sys.exit(main())
             ^^^^^^
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/start.py", line 244, in main
    mainwindow.main(options, args)
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/mainwindow.py", line 1847, in main
    mainwindow = create_window(MainWindow, app, splash, options, args)
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/utils.py", line 289, in create_window
    main.setup()
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/mainwindow.py", line 752, in setup
    internal_plugins = find_internal_plugins()
                       ^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/app/find_plugins.py", line 40, in find_internal_plugins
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
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/plugins/pylint/plugin.py", line 22, in <module>
    from spyder.plugins.pylint.confpage import PylintConfigPage
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/plugins/pylint/confpage.py", line 16, in <module>
    from spyder.plugins.pylint.main_widget import (MAX_HISTORY_ENTRIES,
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/plugins/pylint/main_widget.py", line 90, in <module>
    class CategoryItem(QTreeWidgetItem):
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/plugins/pylint/main_widget.py", line 102, in CategoryItem
    'icon': ima.icon("convention")
            ^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/rq3q8ys9s602i7x7fn4ykvkiizzw5w34-python3.11-spyder-5.5.0/lib/python3.11/site-packages/spyder/utils/icon_manager.py", line 439, in icon
    kwargs['color_disabled'] = QStylePalette.COLOR_DISABLED
                               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: type object 'DarkPalette' has no attribute 'COLOR_DISABLED'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Have spyder installed on nixos
2. start it in the terminal via: '$ spyder'
3. Observe Error

### Expected behavior
Spyder should start its IDE.

### Screenshots
-

### Additional context
-

### Notify maintainers
@GaetanLepage
@bjornfor

### Metadata
```
$ nix-shell -p nix-info --run "nix-info -m"                                          ─╯
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.65, NixOS, 23.11 (Tapir), 23.11.1494.b4372c4924d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275118
