From: "fansari" <fansari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd NOT authorized for action: access_pcsc
Date: Sat, 30 Nov 2024 14:39:03 +0000
Message-ID: <290926.c2508982275@nixpkgs.nixlore.dev>
In-Reply-To: <290926@nixpkgs.nixlore.dev>
References: <290926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290926#issuecomment-2508982275
X-GitHub-Login: fansari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know whether this is related (I use Fedora) but today I wanted to use gpg with Yubikey and "gpg2 --card-status" did not find a smart card although the Yubikey was plugged and visible with "lsusb". A reboot of my PC did not fix it.

I found these lines with "systemctl status pcscd" and restarted the daemon. After this the card was found.

```
Nov 30 15:08:01 bat.localdomain systemd[1]: Started pcscd.service - PC/SC Smart Card Daemon.
Nov 30 15:08:01 bat.localdomain (pcscd)[2481]: pcscd.service: Referenced but unset environment variable evaluates to an empty string: PCSCD_ARGS
Nov 30 15:08:23 bat.localdomain pcscd[2481]: 00000000 ../src/auth.c:145:IsClientAuthorized() Process 2605 (user: 987) is NOT authorized for action: access_pcsc
Nov 30 15:08:23 bat.localdomain pcscd[2481]: 00000096 ../src/winscard_svc.c:357:ContextThread() Rejected unauthorized PC/SC client
```

This means  I have to restart this daemon first before I can use gpg with Yubikey.

OS: Fedora 41 Silverblue
version: pcsc-lite-2.3.0-1.fc41.x86_64
