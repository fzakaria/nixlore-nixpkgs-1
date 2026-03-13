From: "bernborgess" <bernborgess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printer problem with hplipWithPlugin (HP Laserjet 1020)
Date: Fri, 13 Mar 2026 13:11:45 +0000
Message-ID: <277377.c4054973337@nixpkgs.nixlore.dev>
In-Reply-To: <277377@nixpkgs.nixlore.dev>
References: <277377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277377#issuecomment-4054973337
X-GitHub-Login: bernborgess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to setup the printer with that command, but I'm getting this error:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix-shell -p hplipWithPlugin --run 'sudo -E hp-setup'
[sudo] password for bernborgess: 
/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/share/hplip/setup.py:83: SyntaxWarning: invalid escape sequence '\*'
  ("To specify the port on a multi-port JetDirect:", "--port=<port> (Valid values are 1\*, 2, and 3. \*default)", "option", False),
/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/share/hplip/setup.py:87: SyntaxWarning: invalid escape sequence '\*'
  ("Type of queue(s) to install:", "-t<typelist> or --type=<typelist>. <typelist>: print*, fax\* (\*default) (-i mode only)", "option", False),

HP Linux Imaging and Printing System (ver. 3.25.2)
Printer/Fax Setup Utility ver. 9.0

Copyright (c) 2001-18 HP Development Company, LP
This software comes with ABSOLUTELY NO WARRANTY.
This is free software, and you are welcome to distribute it
under certain conditions. See COPYING file for more details.

/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/share/hplip/base/LedmWifi.py:34: SyntaxWarning: invalid escape sequence '\d'
  http_result_pat = re.compile("""HTTP/\d.\d\s(\d+)""", re.I)
QStandardPaths: runtime directory '/run/user/1000' is not owned by UID 0, but a directory permissions 0700 owned by UID 1000 GID 100
Searching... (bus=usb, search=(None), desc=0)
Traceback (most recent call last):
  File "/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/share/hplip/ui5/setupdialog.py", line 1400, in NextButton_clicked
    self.showAddPrinterPage()
    ~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/share/hplip/ui5/setupdialog.py", line 727, in showAddPrinterPage
    self.readwriteFaxInformation()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File "/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/share/hplip/ui5/setupdialog.py", line 1167, in readwriteFaxInformation
    d = fax.getFaxDevice(self.fax_uri, disable_dbus=True)
  File "/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/share/hplip/fax/fax.py", line 547, in getFaxDevice
    return MarvellFaxDevice(device_uri, printer_name, callback, fax_type, disable_dbus)
  File "/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/share/hplip/fax/marvellfax.py", line 92, in __init__
    sendfax_a_path = os.readlink(sendfax_path+"/hp-sendfax")
OSError: [Errno 22] Invalid argument: '/nix/store/rmvgsz0wk0jp3igzp1nqi4nys91mlxlk-hplip-3.25.2/bin/hp-sendfax'
/tmp/nix-shell-3361-3734710017/rc: line 3:  3403 Aborted                    sudo -E hp-setup

```
I wonder if this is the same issue or if I should create a new one.
