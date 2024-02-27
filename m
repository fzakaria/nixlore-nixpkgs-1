From: "boustanihani" <boustanihani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: woeusbgui fails to start (package "woeusb-ng")
Date: Tue, 27 Feb 2024 22:44:30 +0000
Message-ID: <291932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291932
X-GitHub-Login: boustanihani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`woeusbgui` fails to start ( package: `woeusb-ng` )

I am using NixOS 23.11 and Gnome. System is up to date, nothing special installed.

Error =>
```
[user:~]$ woeusbgui 
Traceback (most recent call last):
  File "/nix/store/hs4r4kavb72qgzz8xs9d22689aqmnyd9-woeusb-ng-0.2.12/bin/..woeusbgui-wrapped-wrapped", line 34, in <module>
    import WoeUSB.gui
  File "/nix/store/hs4r4kavb72qgzz8xs9d22689aqmnyd9-woeusb-ng-0.2.12/lib/python3.11/site-packages/WoeUSB/gui.py", line 17, in <module>
    app = wx.App()
          ^^^^^^^^
  File "/nix/store/2798pwc36wnsv8mbzximn76n3p5p9d18-python3.11-wxPython-4.2.1/lib/python3.11/site-packages/wx/core.py", line 2197, in __init__
    raise SystemExit(msg)
SystemExit: Unable to access the X Display, is $DISPLAY set properly?

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/hs4r4kavb72qgzz8xs9d22689aqmnyd9-woeusb-ng-0.2.12/bin/..woeusbgui-wrapped-wrapped", line 39, in <module>
    WoeUSB.utils.update_policy_to_allow_for_running_gui_as_root(__file__)
  File "/nix/store/hs4r4kavb72qgzz8xs9d22689aqmnyd9-woeusb-ng-0.2.12/lib/python3.11/site-packages/WoeUSB/utils.py", line 385, in update_policy_to_allow_for_running_gui_as_root
    with open("/nix/store/hs4r4kavb72qgzz8xs9d22689aqmnyd9-woeusb-ng-0.2.12/share/polkit-1/actions/com.github.woeusb.woeusb-ng.policy", "w") as file:
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 30] Read-only file system: '/nix/store/hs4r4kavb72qgzz8xs9d22689aqmnyd9-woeusb-ng-0.2.12/share/polkit-1/actions/com.github.woeusb.woeusb-ng.policy'
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/291932
