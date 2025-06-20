From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/mailman: crash loop
Date: Fri, 20 Jun 2025 18:56:44 +0000
Message-ID: <418498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/418498
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After updating my host to the latest nixos master, the systemd unit mailman.service is in a failed state

### Steps to reproduce

`nix build github:yuyuyureka/nixpkgs/hyperkitty#nixosTests.mailman` on aarch64-linux or x86_64-linux (the custom branch is needed because otherwise you run into #418492  first)

### Expected behaviour

The mailman service should start

### Screenshots

_No response_

### Relevant log output
```console
Jun 20 20:48:57 yuyu systemd[1]: Starting GNU Mailman Master Process...
Jun 20 20:48:57 yuyu mailman[3783]: Traceback (most recent call last):
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/80ldvcwzaxidq4s1n6m2x3qx5zx1zsrp-python3.13-mailman-3.3.9/bin/mailman", line 8, in <module>
Jun 20 20:48:57 yuyu mailman[3783]:     sys.exit(main())
Jun 20 20:48:57 yuyu mailman[3783]:              ~~~~^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/click/core.py", line 1161, in __call__
Jun 20 20:48:57 yuyu mailman[3783]:     return self.main(*args, **kwargs)
Jun 20 20:48:57 yuyu mailman[3783]:            ~~~~~~~~~^^^^^^^^^^^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/click/core.py", line 1081, in main
Jun 20 20:48:57 yuyu mailman[3783]:     with self.make_context(prog_name, args, **extra) as ctx:
Jun 20 20:48:57 yuyu mailman[3783]:          ~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/click/core.py", line 949, in make_context
Jun 20 20:48:57 yuyu mailman[3783]:     self.parse_args(ctx, args)
Jun 20 20:48:57 yuyu mailman[3783]:     ~~~~~~~~~~~~~~~^^^^^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/click/core.py", line 1653, in parse_args
Jun 20 20:48:57 yuyu mailman[3783]:     rest = super().parse_args(ctx, args)
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/click/core.py", line 1417, in parse_args
Jun 20 20:48:57 yuyu mailman[3783]:     value, args = param.handle_parse_result(ctx, opts, args)
Jun 20 20:48:57 yuyu mailman[3783]:                   ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/click/core.py", line 2403, in handle_parse_result
Jun 20 20:48:57 yuyu mailman[3783]:     value = self.process_value(ctx, value)
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/click/core.py", line 2365, in process_value
Jun 20 20:48:57 yuyu mailman[3783]:     value = self.callback(ctx, self, value)
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/mailman/bin/mailman.py", line 95, in initialize_config
Jun 20 20:48:57 yuyu mailman[3783]:     initialize(value)
Jun 20 20:48:57 yuyu mailman[3783]:     ~~~~~~~~~~^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/mailman/core/initialize.py", line 229, in initialize
Jun 20 20:48:57 yuyu mailman[3783]:     initialize_2(propagate_logs=propagate_logs)
Jun 20 20:48:57 yuyu mailman[3783]:     ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/mailman/core/initialize.py", line 199, in initialize_2
Jun 20 20:48:57 yuyu mailman[3783]:     initialize_commands()
Jun 20 20:48:57 yuyu mailman[3783]:     ~~~~~~~~~~~~~~~~~~~^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/mailman/app/commands.py", line 29, in initialize
Jun 20 20:48:57 yuyu mailman[3783]:     add_components('commands', IEmailCommand, config.commands)
Jun 20 20:48:57 yuyu mailman[3783]:     ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/mailman/utilities/modules.py", line 218, in add_components
Jun 20 20:48:57 yuyu mailman[3783]:     for component_class in find_pluggable_components(subpackage, interface):
Jun 20 20:48:57 yuyu mailman[3783]:                            ~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/mailman/utilities/modules.py", line 177, in find_pluggable_components
Jun 20 20:48:57 yuyu mailman[3783]:     yield from find_components('mailman.' + subpackage, interface)
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/mailman/utilities/modules.py", line 150, in find_components
Jun 20 20:48:57 yuyu mailman[3783]:     module = import_module(module_name)
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/python3.13/importlib/__init__.py", line 88, in import_module
Jun 20 20:48:57 yuyu mailman[3783]:     return _bootstrap._gcd_import(name[level:], package, level)
Jun 20 20:48:57 yuyu mailman[3783]:            ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
Jun 20 20:48:57 yuyu mailman[3783]:   File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
Jun 20 20:48:57 yuyu mailman[3783]:   File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
Jun 20 20:48:57 yuyu mailman[3783]:   File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
Jun 20 20:48:57 yuyu mailman[3783]:   File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
Jun 20 20:48:57 yuyu mailman[3783]:   File "<frozen importlib._bootstrap_external>", line 1026, in exec_module
Jun 20 20:48:57 yuyu mailman[3783]:   File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
Jun 20 20:48:57 yuyu mailman[3783]:   File "/nix/store/l5skghyl4yz3d7g457v15j3asgfwb6zk-python3-3.13.4-env/lib/python3.13/site-packages/mailman/commands/cli_gatenews.py", line 24, in <module>
Jun 20 20:48:57 yuyu mailman[3783]:     import nntplib
Jun 20 20:48:57 yuyu mailman[3783]: ModuleNotFoundError: No module named 'nntplib'
Jun 20 20:48:57 yuyu systemd[1]: mailman.service: Control process exited, code=exited, status=1/FAILURE
Jun 20 20:48:57 yuyu systemd[1]: mailman.service: Failed with result 'exit-code'.
Jun 20 20:48:57 yuyu systemd[1]: Failed to start GNU Mailman Master Process.
Jun 20 20:48:58 yuyu systemd[1]: mailman.service: Scheduled restart job, restart counter is at 5.
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.3, NixOS, 25.11 (Xantusia), 25.11.20250620.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.94.0-dev-pre20250620-35c3bfd
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux, x86_64-v4-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/yuka/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/yuka/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/yuka/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/yuka/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/lcidp14qfbfks3w75xq9i2pzl329aqvg-lix-2.94.0-dev-pre20250620-35c3bfd/share`
 - nixpkgs: `/nix/store/rvsh7j4qiq789nkvyfdd864vww59waz4-source`

### Notify maintainers

@alyssais

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/418498
