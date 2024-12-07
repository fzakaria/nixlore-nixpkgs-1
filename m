From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: woeusbgui fails to start (package "woeusb-ng")
Date: Sat, 07 Dec 2024 17:52:23 +0000
Message-ID: <291932.c2525260320@nixpkgs.nixlore.dev>
In-Reply-To: <291932@nixpkgs.nixlore.dev>
References: <291932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291932#issuecomment-2525260320
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still same error using `NixOS 24.11`.
By the way, I am using `XORG` (not `WAYLAND`) !
And I am not interested in `woeusb-ng` anymore because it is no longer maintained, last commit over a year ago.
```
Traceback (most recent call last):
  File "/nix/store/c8mzyq1vwikw8sqzgwsngsdapcs6a2fq-woeusb-ng-0.2.12/bin/..woeusbgui-wrapped-wrapped", line 34, in <module>
    import WoeUSB.gui
  File "/nix/store/c8mzyq1vwikw8sqzgwsngsdapcs6a2fq-woeusb-ng-0.2.12/lib/python3.12/site-packages/WoeUSB/gui.py", line 17, in <module>
    app = wx.App()
          ^^^^^^^^
  File "/nix/store/gchy6n7gc42hyamg0my4ldzyx857crq9-python3.12-wxpython-4.2.2/lib/python3.12/site-packages/wx/core.py", line 2197, in __init__
    raise SystemExit(msg)
SystemExit: Unable to access the X Display, is $DISPLAY set properly?

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/c8mzyq1vwikw8sqzgwsngsdapcs6a2fq-woeusb-ng-0.2.12/bin/..woeusbgui-wrapped-wrapped", line 39, in <module>
    WoeUSB.utils.update_policy_to_allow_for_running_gui_as_root(__file__)
  File "/nix/store/c8mzyq1vwikw8sqzgwsngsdapcs6a2fq-woeusb-ng-0.2.12/lib/python3.12/site-packages/WoeUSB/utils.py", line 385, in update_policy_to_allow_for_running_gui_as_root
    with open("/nix/store/c8mzyq1vwikw8sqzgwsngsdapcs6a2fq-woeusb-ng-0.2.12/share/polkit-1/actions/com.github.woeusb.woeusb-ng.policy", "w") as file:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/c8mzyq1vwikw8sqzgwsngsdapcs6a2fq-woeusb-ng-0.2.12/share/polkit-1/actions/com.github.woeusb.woeusb-ng.policy'
```
