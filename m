From: "siryoussef" <siryoussef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blivet-gui: not opening
Date: Fri, 13 Jun 2025 21:25:03 +0000
Message-ID: <416549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416549
X-GitHub-Login: siryoussef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

blivet-gui doesn't start from it's icon on my kde-plasma, the created desktop icon is faulty (it fails giving an error: can't find /usr/bin/blivet-gui) , from the terminal it tries to launch the gtk app but fails with the error in the log

### Steps to reproduce

Install blivet-gui from either nixos or home-manager from either the stable (25.05) or the unstable nixpkgs & try to launch it from the app menu or the terminal

### Expected behaviour

to start blivet-gui app from the app menu normally

### Screenshots

_No response_

### Relevant log output
```console

File "/nix/store/plwhf83dhlj9ph36nhdcy1gwfwx81p84-libblockdev-3.3.0-python/lib/python3.12/site-packages/gi/overrides/BlockDev.py", line 1257, in wrapped
    ret = orig_obj(*args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/plwhf83dhlj9ph36nhdcy1gwfwx81p84-libblockdev-3.3.0-python/lib/python3.12/site-packages/gi/overrides/BlockDev.py", line 892, in lvm_lvs
    return _lvm_lvs(vg_name)
           ^^^^^^^^^^^^^^^^^
gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name com.redhat.lvmdbus1 was not provided by any .service files (2)

During handling of the above exception, another exception occurred:


  File "/nix/store/aq0nk51wwy6qwv7n04my9vvjmwq00kpb-blivet-gui-2.6.0/lib/python3.12/site-packages/blivetgui/communication/server.py", line 270, in _blivet_utils_init
    self.blivet_utils = BlivetUtils(*args)
                        ^^^^^^^^^^^^^^^^^^
  File "/nix/store/aq0nk51wwy6qwv7n04my9vvjmwq00kpb-blivet-gui-2.6.0/lib/python3.12/site-packages/blivetgui/blivet_utils.py", line 169, in __init__
    self.blivet_reset()
  File "/nix/store/aq0nk51wwy6qwv7n04my9vvjmwq00kpb-blivet-gui-2.6.0/lib/python3.12/site-packages/blivetgui/blivet_utils.py", line 1550, in blivet_reset
    self.storage.reset()
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/blivet.py", line 155, in reset
    self.devicetree.populate(cleanup_only=cleanup_only)
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/populator/populator.py", line 465, in populate
    self._populate()
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/populator/populator.py", line 512, in _populate
    self.handle_device(dev)
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/populator/populator.py", line 287, in handle_device
    self._add_name(name)
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/populator/populator.py", line 149, in _add_name
    if name not in self.names:
                   ^^^^^^^^^^
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
           ^^^^^^^^^^^^^^^^^^
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/devicetree.py", line 152, in names
    lv_info = list(lvs_info.cache.keys())
                   ^^^^^^^^^^^^^^
  File "/nix/store/r0gsf8kdilg0nd45w1xdvphmjv6z1jyd-python3.12-blivet-3.12.1/lib/python3.12/site-packages/blivet/static_data/lvm_info.py", line 48, in cache
    lvs = blockdev.lvm.lvs()
          ^^^^^^^^^^^^^^^^^^
  File "/nix/store/plwhf83dhlj9ph36nhdcy1gwfwx81p84-libblockdev-3.3.0-python/lib/python3.12/site-packages/gi/overrides/BlockDev.py", line 1279, in wrapped
    raise transform[1](msg)
gi.overrides.BlockDev.LVMError: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name com.redhat.lvmdbus1 was not provided by any .service files
------------------------------
  File "/nix/store/aq0nk51wwy6qwv7n04my9vvjmwq00kpb-blivet-gui-2.6.0/bin/.blivet-gui-wrapped", line 121, in <module>
    main()
  File "/nix/store/aq0nk51wwy6qwv7n04my9vvjmwq00kpb-blivet-gui-2.6.0/bin/.blivet-gui-wrapped", line 115, in main
    BlivetGUI(client, exclusive_disks=options.disks, keep_above=options.keep_above, auto_dev_updates=options.auto_dev_updates)
  File "/nix/store/aq0nk51wwy6qwv7n04my9vvjmwq00kpb-blivet-gui-2.6.0/lib/python3.12/site-packages/blivetgui/blivetgui.py", line 119, in __init__
    self.blivet_init()
  File "/nix/store/aq0nk51wwy6qwv7n04my9vvjmwq00kpb-blivet-gui-2.6.0/lib/python3.12/site-packages/blivetgui/blivetgui.py", line 817, in blivet_init
    self._reraise_exception(ret.exception, ret.traceback, message,
  File "/nix/store/aq0nk51wwy6qwv7n04my9vvjmwq00kpb-blivet-gui-2.6.0/lib/python3.12/site-packages/blivetgui/blivetgui.py", line 248, in _reraise_exception
    raise type(exception)(message + "\n" + str(exception) + "\n" + traceback)


```
### Additional context

_No response_

### System metadata

warning: Nix search path entry '/home/youssef/.nix-defexpr/channels' does not exist, ignoring
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)
@CyberShadow  @jfvillablanca
https://github.com/NixOS/nixpkgs/pull/260572#issuecomment-1868560280

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/416549
