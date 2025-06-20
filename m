From: "ArchercatNEO" <ArchercatNEO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {python313Packages.pyliblo,raysession}: drop
Date: Fri, 20 Jun 2025 19:02:41 +0000
Message-ID: <418499.c2992559209@nixpkgs.nixlore.dev>
In-Reply-To: <418499@nixpkgs.nixlore.dev>
References: <418499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418499#issuecomment-2992559209
X-GitHub-Login: ArchercatNEO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a python package the compilation suceeds just fine but once it runs there's a missing `cgitb` module
```
❯ ./result/bin/raysession
Traceback (most recent call last):
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/.raysession.py-wrapped", line 16, in <module>
    from gui_session import SignaledSession
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/gui_session.py", line 6, in <module>
    from client_properties_dialog import NsmClientPropertiesDialog
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/client_properties_dialog.py", line 12, in <module>
    from child_dialogs import ChildDialog
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/child_dialogs.py", line 23, in <module>
    import ui.save_template_session
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/ui/save_template_session.py", line 109, in <module>
    from surclassed_widgets import FakeToolButton
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/surclassed_widgets.py", line 12, in <module>
    from patchbay import filter_frame, PatchGraphicsView
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/patchbay/__init__.py", line 1, in <module>
    from .patchbay_manager import PatchbayManager, patchcanvas
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/patchbay/patchbay_manager.py", line 14, in <module>
    from .patchcanvas import patchcanvas, PortType, PortSubType, PortMode
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/patchbay/patchcanvas/__init__.py", line 32, in <module>
    from .patchcanvas import *
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/patchbay/patchcanvas/patchcanvas.py", line 51, in <module>
    from .box_widget import BoxWidget
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/patchbay/patchcanvas/box_widget.py", line 19, in <module>
    from .box_widget_moth import BoxWidgetMoth, UnwrapButton, TitleLine
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/patchbay/patchcanvas/box_widget_moth.py", line 50, in <module>
    from .portgroup_widget import PortgroupWidget
  File "/nix/store/szsxkpa9g3l970ki3cddp21j2dxl8sb5-raysession-0.14.4/share/raysession/src/gui/patchbay/patchcanvas/portgroup_widget.py", line 22, in <module>
    from cgitb import text
ModuleNotFoundError: No module named 'cgitb'

```
