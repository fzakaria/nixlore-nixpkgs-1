From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet-gui: not opening
Date: Sat, 13 Dec 2025 07:25:33 +0000
Message-ID: <416549.c3649074366@nixpkgs.nixlore.dev>
In-Reply-To: <416549@nixpkgs.nixlore.dev>
References: <416549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416549#issuecomment-3649074366
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a slightly different backtrace these days, although still can't open it:
```python
Traceback (most recent call last):
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 230, in _check_technologies
    self._tech_info.check_fn(tech, mode)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^
gi.repository.GLib.GError: g-bd-utils-module-error-quark: DBus service 'com.redhat.lvmdbus1' not available (3)

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/smggfx60gifjfwg5lyyhp3brid0ws9pf-blivet-gui-2.6.0/bin/.blivet-gui-wrapped", line 39, in <module>
    from blivetgui.dialogs.message_dialogs import ErrorDialog
  File "/nix/store/smggfx60gifjfwg5lyyhp3brid0ws9pf-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/dialogs/message_dialogs.py", line 31, in <module>
    from .helpers import adjust_scrolled_size
  File "/nix/store/smggfx60gifjfwg5lyyhp3brid0ws9pf-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/dialogs/helpers.py", line 34, in <module>
    from blivet import devicefactory
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devicefactory.py", line 25, in <module>
    from .devices import BTRFSDevice, DiskDevice
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devices/__init__.py", line 24, in <module>
    from .storage import StorageDevice
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devices/storage.py", line 33, in <module>
    from ..formats import get_format, DeviceFormat
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/formats/__init__.py", line 746, in <module>
    from . import biosboot, disklabel, dmraid, fslib, fs, luks, lvmpv, mdraid, multipath, prepboot, swap, stratis
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/formats/lvmpv.py", line 36, in <module>
    from ..devicelibs import lvm
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devicelibs/lvm.py", line 159, in <module>
    @needs_config_refresh
     ^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devicelibs/lvm.py", line 147, in needs_config_refresh
    if not availability.BLOCKDEV_LVM_PLUGIN.available:
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 96, in available
    return self.availability_errors == []
           ^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 81, in availability_errors
    _errors = self._method.availability_errors(self)
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 247, in availability_errors
    tech_missing = self._check_technologies()
  File "/nix/store/ylp0xxvw0gry64bw5gwy2s0jq4xhcxpm-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/tasks/availability.py", line 232, in _check_technologies
    errors.append("%s: %s" % (tech.value_name, e.message))
                              ^^^^^^^^^^^^^^^
AttributeError: 'LVMTech' object has no attribute 'value_name'
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9-zen1, NixOS, 25.11 (Xantusia), 25.11.20251209.09eb77e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/wdqrnd6fkxdsf4xn2kkfa8f42shfw0i3-source`
