From: "BashBandito" <BashBandito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Yubikey-Manager-Qt won't detect Yubikey when inserted into device
Date: Mon, 30 Sep 2024 00:40:19 +0000
Message-ID: <345391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345391
X-GitHub-Login: BashBandito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I installed `yubikey-manager-qt` from nixpkgs on the unstable channel and when I load the application and then insert my yubikey into my system, the application doesn't detect the yubikey.

On the other hand, `yubikey-manager` which is the CLI version of the app on nixpkgs, it detects my yubikey.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `yubikey-manager-qt` on NixOS via unstable channel.
2. Load yubikey manager
3. Insert yubikey into device

### Expected behavior
The application should be detecting the yubikey inserted into my device.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Here is the terminal output when the yubikey is inserted into the device while `yubikey-manager-qt` is open.
```
[user@nixos:~]$ ykman-gui
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "&Yes" msgid_plural: "" msgctxt: "@action:
button"
kf.i18n: KLocalizedString: Using an empty domain, fix the code. msgid: "&No" msgid_plural: "" msgctxt: "@action:b
utton"
qrc:/qml/main.qml:96:5: QML Shortcut: Shortcut: Only binding to one of multiple key bindings associated with 4. U
se 'sequences: [ <key> ]' to bind to all of them.
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"qrc:///py/yubikey.py\", line 53, in <module>\n
   from ykman.otp import (\n\nImportError: cannot import name '_PrepareUploadFailed' from 'ykman.otp' (/nix/stor
e/f8lya6qv5flq7qia0y394dqmpjmmn7gy-python3.12-yubikey-manager-5.5.1/lib/python3.12/site-packages/ykman/otp.py)\n"
qml: Cannot import module: yubikey (Traceback (most recent call last):

 File "qrc:///py/yubikey.py", line 53, in <module>
   from ykman.otp import (

ImportError: cannot import name '_PrepareUploadFailed' from 'ykman.otp' (/nix/store/f8lya6qv5flq7qia0y394dqmpjmmn
7gy-python3.12-yubikey-manager-5.5.1/lib/python3.12/site-packages/ykman/otp.py)
)
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError:
name 'yubikey' is not defined\n"
qml: Function not found: 'yubikey.init' (Traceback (most recent call last):

 File "<string>", line 1, in <module>

NameError: name 'yubikey' is not defined
)
"PyOtherSide error: Traceback (most recent call last):\n\n  File \"<string>\", line 1, in <module>\n\nNameError:
name 'yubikey' is not defined\n"
qml: Function not found: 'yubikey.controller.refresh' (Traceback (most recent call last):

 File "<string>", line 1, in <module>
```
### Notify maintainers

@avdv

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345391
