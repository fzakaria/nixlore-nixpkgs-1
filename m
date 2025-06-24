From: "TutchMe" <TutchMe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blivet-gui: not opening
Date: Tue, 24 Jun 2025 22:09:42 +0000
Message-ID: <416549.c3002025079@nixpkgs.nixlore.dev>
In-Reply-To: <416549@nixpkgs.nixlore.dev>
References: <416549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416549#issuecomment-3002025079
X-GitHub-Login: TutchMe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get pretty much the same error as @siryoussef even when using the updated pkg. Except for using the 6_13_hardened kernel, my system is the same as of @siryoussef.
My error looks like this:
```
  File "/nix/store/jpwi55dsz4pain7kkmgn60mlad1b7z53-libblockdev-3.3.0-python/lib/python3.13/site-packages/gi/overrides/BlockDev.py", line 1257, in wrapped
    ret = orig_obj(*args, **kwargs)
  File "/nix/store/jpwi55dsz4pain7kkmgn60mlad1b7z53-libblockdev-3.3.0-python/lib/python3.13/site-packages/gi/overrides/BlockDev.py", line 892, in lvm_lvs
    return _lvm_lvs(vg_name)
gi.repository.GLib.GError: g-dbus-error-quark: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name com.redhat.lvmdbus1 was not provided by any .service files (2)

During handling of the above exception, another exception occurred:


  File "/nix/store/h9jamfmx75kissxchmirdkmrwd2m3a39-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/communication/server.py", line 270, in _blivet_utils_init
    self.blivet_utils = BlivetUtils(*args)
                        ~~~~~~~~~~~^^^^^^^
  File "/nix/store/h9jamfmx75kissxchmirdkmrwd2m3a39-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/blivet_utils.py", line 169, in __init__
    self.blivet_reset()
    ~~~~~~~~~~~~~~~~~^^
  File "/nix/store/h9jamfmx75kissxchmirdkmrwd2m3a39-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/blivet_utils.py", line 1550, in blivet_reset
    self.storage.reset()
    ~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/blivet.py", line 155, in reset
    self.devicetree.populate(cleanup_only=cleanup_only)
    ~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/populator/populator.py", line 465, in populate
    self._populate()
    ~~~~~~~~~~~~~~^^
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/populator/populator.py", line 512, in _populate
    self.handle_device(dev)
    ~~~~~~~~~~~~~~~~~~^^^^^
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/populator/populator.py", line 287, in handle_device
    self._add_name(name)
    ~~~~~~~~~~~~~~^^^^^^
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/populator/populator.py", line 149, in _add_name
    if name not in self.names:
                   ^^^^^^^^^^
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/threads.py", line 49, in run_with_lock
    return m(*args, **kwargs)
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/devicetree.py", line 152, in names
    lv_info = list(lvs_info.cache.keys())
                   ^^^^^^^^^^^^^^
  File "/nix/store/7fnkif1qrw98slm94sba360hd4xb6y4q-python3.13-blivet-3.12.1/lib/python3.13/site-packages/blivet/static_data/lvm_info.py", line 48, in cache
    lvs = blockdev.lvm.lvs()
  File "/nix/store/jpwi55dsz4pain7kkmgn60mlad1b7z53-libblockdev-3.3.0-python/lib/python3.13/site-packages/gi/overrides/BlockDev.py", line 1279, in wrapped
    raise transform[1](msg)
gi.overrides.BlockDev.LVMError: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name com.redhat.lvmdbus1 was not provided by any .service files
------------------------------
  File "/nix/store/h9jamfmx75kissxchmirdkmrwd2m3a39-blivet-gui-2.6.0/bin/.blivet-gui-wrapped", line 121, in <module>
    main()
    ~~~~^^
  File "/nix/store/h9jamfmx75kissxchmirdkmrwd2m3a39-blivet-gui-2.6.0/bin/.blivet-gui-wrapped", line 115, in main
    BlivetGUI(client, exclusive_disks=options.disks, keep_above=options.keep_above, auto_dev_updates=options.auto_dev_updates)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h9jamfmx75kissxchmirdkmrwd2m3a39-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/blivetgui.py", line 119, in __init__
    self.blivet_init()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/h9jamfmx75kissxchmirdkmrwd2m3a39-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/blivetgui.py", line 817, in blivet_init
    self._reraise_exception(ret.exception, ret.traceback, message,
    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
                            dialog_window=loading_window)
                            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/h9jamfmx75kissxchmirdkmrwd2m3a39-blivet-gui-2.6.0/lib/python3.13/site-packages/blivetgui/blivetgui.py", line 248, in _reraise_exception
    raise type(exception)(message + "\n" + str(exception) + "\n" + traceback)
```
