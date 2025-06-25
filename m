From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keymap-drawer: init at 0.22.0
Date: Wed, 25 Jun 2025 23:38:29 +0000
Message-ID: <420068.c3006530602@nixpkgs.nixlore.dev>
In-Reply-To: <420068@nixpkgs.nixlore.dev>
References: <420068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420068#issuecomment-3006530602
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I'm not sure if this package even supports darwin (I can't find it mentioned anywhere upstream).

These logs seem to indicate the `tree_sitter_devicetree` module (a transitive dependency) is trying to import a `parser` library, and cypthon can't find it:
```
Did not find version 0.22.0 in the output of the command /nix/store/1p0c95n6272qh059q14qrc6chpvcwv6x-python3.13-keymap-drawer-0.22.0/bin/keymap --version

Traceback (most recent call last):
  File "{{storeDir}}/bin/.keymap-wrapped", line 6, in <module>
    from keymap_drawer.__main__ import main
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/__main__.py", line 17, in <module>
    from keymap_drawer.draw import KeymapDrawer
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/__init__.py", line 3, in <module>
    from .draw import KeymapDrawer
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/draw.py", line 13, in <module>
    from keymap_drawer.draw.combo import ComboDrawerMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/combo.py", line 8, in <module>
    from keymap_drawer.draw.utils import UtilsMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/utils.py", line 11, in <module>
    from keymap_drawer.draw.glyph import GlyphMixin
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/draw/glyph.py", line 20, in <module>
    from keymap_drawer.keymap import KeymapData, LayoutKey
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/keymap.py", line 14, in <module>
    from keymap_drawer.physical_layout import PhysicalLayout, PhysicalLayoutGenerator
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/physical_layout.py", line 24, in <module>
    from keymap_drawer.dts import DeviceTree
  File "{{storeDir}}/lib/python3.13/site-packages/keymap_drawer/dts.py", line 16, in <module>
    import tree_sitter_devicetree as ts
  File "{{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/__init__.py", line 1, in <module>
    from ._binding import language
ImportError: dlopen({{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/_binding.cpython-313-darwin.so, 0x0002): Library not loaded: parser
  Referenced from: <F0D5A9F8-FECD-3275-A29C-121AABBC74EC> {{storeDir}}/lib/python3.13/site-packages/tree_sitter_devicetree/_binding.cpython-313-darwin.so
  Reason: tried: 'parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache), '//parser' (no such file), '/usr/local/lib/parser' (no such file), '/usr/lib/parser' (no such file, not in dyld cache)

error: Cannot build '/nix/store/wcw17f8sk7anm3wpzhdji71xpf8v1lc7-python3.13-keymap-drawer-0.22.0.drv'.
```
This gets caught by the `versionCheckHook` when it tries to run `keymap --version`.

I can mark it as `broken` on darwin, or I can specify `platforms` as linux[^1], or I can investigate possible solutions (if anyone has ideas).

[^1]: or use `buildPythonModule`'s `disabled` attr on darwin?
