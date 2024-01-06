From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switching to nixpkgs-unstable breaks keyboard special function shortcut for rfkill
Date: Sat, 06 Jan 2024 01:10:44 +0000
Message-ID: <261880.c1879475500@nixpkgs.nixlore.dev>
In-Reply-To: <261880@nixpkgs.nixlore.dev>
References: <261880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261880#issuecomment-1879475500
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I experienced the same issue after upgrading from NixOS 23.05 [1216a5b](https://github.com/NixOS/nixpkgs/commit/1216a5ba22a93a4a3a3bfdb4bff0f4727c576fcc) to NixOS 23.11 [d02ffbb](https://github.com/NixOS/nixpkgs/commit/d02ffbbe834b5599fc5f134e644e49397eb07188) (although I use Xmonad instead of KDE) and I was able to find the root cause of this issue:
> 
> The [rfkill driver of the Linux kernel](https://www.kernel.org/doc/html/latest/driver-api/rfkill.html) provides the rfkill-input module which handles the `XF86XK_RFKill` key. However, the Kconfig option `RFKILL_INPUT` can be used to disable the rfkill-input module and the default value of this option depends on the Kconfig option `EXPERT` which was changed in [3b07356](https://github.com/NixOS/nixpkgs/commit/3b07356d2d55c5eacc7a11eb08c3a8de97884b2f). Hence, `RFKILL_INPUT` is currently disabled and this issue surfaces when using a desktop environment which does not handle the `XF86XK_RFKill` key.
> 
> @RaitoBezarius This change seems unintentional. As this is a regression, `RFKILL_INPUT` should probably be set to `yes` again, right?
> 
> @NovaViper It could also be the case that the keyboard layout misinterprets this key. Did you verify (e.g., using `xev`) that the key code `XF86XK_RFKill` is actually sent? If yes, then it's probably a good idea to report this problem to the KDE developers because the kernel documentation states that the rfkill-input module is deprecated.

Hey @ibbem, the wi-fi toggle button on my laptop  is sending the following key codes, as shown below from `xev`
```
KeyPress event, serial 39, synthetic NO, window 0x2e00001,
    root 0x4a1, subw 0x0, time 66653062, (151,0), root:(1021,498),
    state 0x10, keycode 255 (keysym 0x1008ffb5, XF86RFKill), same_screen YES,
    XLookupString gives 0 bytes:
    XmbLookupString gives 0 bytes:
    XFilterEvent returns: False

KeyRelease event, serial 39, synthetic NO, window 0x2e00001,
    root 0x4a1, subw 0x0, time 66653062, (151,0), root:(1021,498),
    state 0x10, keycode 255 (keysym 0x1008ffb5, XF86RFKill), same_screen YES,
    XLookupString gives 0 bytes:
    XFilterEvent returns: False
```
