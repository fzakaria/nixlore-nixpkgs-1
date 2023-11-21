From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] protonvpn-gui: 1.12.0 -> 4.1.0-unstable-2023-10-25, protonvpn-gui_legacy: init at 1.12.0
Date: Tue, 21 Nov 2023 16:28:18 +0000
Message-ID: <267259.c1821257353@nixpkgs.nixlore.dev>
In-Reply-To: <267259@nixpkgs.nixlore.dev>
References: <267259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267259#issuecomment-1821257353
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I migrated everything to the latest commit and now the application does not work:
```
Traceback (most recent call last):
  File "/nix/store/iykvasp7za6zwh07s986clxi8bdlkxc7-protonvpn-gui-unstable-2023-10-25/bin/..protonvpn-app-wrapped-wrapped", line 6, in <module>
    from proton.vpn.app.gtk.__main__ import main
  File "/nix/store/iykvasp7za6zwh07s986clxi8bdlkxc7-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/__main__.py", line 26, in <module>
    from proton.vpn.app.gtk.app import App
  File "/nix/store/iykvasp7za6zwh07s986clxi8bdlkxc7-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/app.py", line 27, in <module>
    from proton.vpn.app.gtk.controller import Controller
  File "/nix/store/iykvasp7za6zwh07s986clxi8bdlkxc7-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/controller.py", line 43, in <module>
    from proton.vpn.app.gtk.widgets.headerbar.menu.bug_report_dialog import BugReportForm
  File "/nix/store/iykvasp7za6zwh07s986clxi8bdlkxc7-protonvpn-gui-unstable-2023-10-25/lib/python3.11/site-packages/proton/vpn/app/gtk/widgets/headerbar/menu/bug_report_dialog.py", line 34, in <module>
    from proton.vpn.core.reports import BugReportForm
ModuleNotFoundError: No module named 'proton.vpn.core.reports'
```
The latest version of `proton-vpn-api-core` (0.20.1) launched on Nov 13th removes the reports.py part. The main application code (from Oct. 25th) hasn't been updated to reflect that. It is a mess...
