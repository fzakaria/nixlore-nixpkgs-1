From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Wed, 11 Jun 2025 03:45:34 +0000
Message-ID: <406725.c2961154900@nixpkgs.nixlore.dev>
In-Reply-To: <406725@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#issuecomment-2961154900
X-GitHub-Login: ruffsl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Had a little trouble building building this locally at first, but does seem to run fine using the README instructions:
```shell
$ nordvpn login --token ...
Welcome to NordVPN! You can now connect to VPN by using 'nordvpn connect'.

NOTE: By default, all users who are members of the 'nordvpn' group have permission to control the NordVPN application.
To limit access exclusively to the root user, remove all users from the 'nordvpn' group.

$ nordvpn c
Connecting to France #746 (fr746.nordvpn.com)
You are connected to France #746 (fr746.nordvpn.com)!

$ ip address
...
15: nordlynx: <POINTOPOINT,UP,LOWER_UP> mtu 1420 qdisc noqueue state UNKNOWN group default qlen 1000
    link/none 
    inet ... scope global nordlynx
       valid_lft forever preferred_lft forever
```
---

Any chance of registering the nordvpn binary with the desktop `nordvpn://` URI, to simplify browser based oauth?
```
$ nordvpn login
Continue in the browser: https://api.nordvpn.com/v1/users/oauth/login-redirect?attempt=...
```
KDE Popup: "Error - KIO Client"
```
Could not read file nordvpn://login?action=login&exchange_token=...
```
Related?

- https://github.com/youssefaltai/linux-custom-url-scheme
- https://askubuntu.com/questions/514125/url-protocol-handlers-in-basic-ubuntu-desktop
- https://github.com/NixOS/nixpkgs/issues/18791
