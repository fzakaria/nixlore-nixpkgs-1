From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: no root for wpa-supplicant
Date: Thu, 25 Apr 2024 11:49:56 +0000
Message-ID: <305722.c2076998583@nixpkgs.nixlore.dev>
In-Reply-To: <305722@nixpkgs.nixlore.dev>
References: <305722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305722#issuecomment-2076998583
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> wpa_cli fails when executed as root

I had a look more into this, by adding verbose flags `-dd` to wpa_supplicant. `wpa_cli -i wlan1 status` as root causes wpa-supplicant (running as user wpa-supplicant) to print:

```
basic # [  890.773404] wpa_supplicant[661]: EAPOL: EAP Session-Id not available
basic # [  890.776694] wpa_supplicant[661]: CTRL-DEBUG: ctrl_sock-sendto: sock=15 sndbuf=212992 outq=0 send_len=124
basic # [  890.777858] wpa_supplicant[661]: wlan1: ctrl_iface sendto failed: 13 - Permission denied
```

https://stackoverflow.com/a/60424409 suggests wpa_supplicant replies on a client-provided socket. Here's the code: https://w1.fi/cgit/hostap/tree/wpa_supplicant/ctrl_iface_unix.c#n205 . 

So what looks to be happening is that:

* wpa_cli (as root) will create a socket, passing its filename when communicating over wpa_supplicant's ctrl socket
* wpa_supplicant (running as wpa-supplicant) tries to write to wpa_cli's reply socket, but fails to lack of access

This makes sense: wpa-supplicant likely doesn't have access to the socket that wpa_cli (a private file owned by root?).

I'm not sure what the expected working behaviour is here, to have wpa_cli work with an unprivileged wpa_supplicant.
