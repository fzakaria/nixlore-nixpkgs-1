From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clatd: add module and test
Date: Sun, 28 Apr 2024 14:03:24 +0000
Message-ID: <305844.c2081494459@nixpkgs.nixlore.dev>
In-Reply-To: <305844@nixpkgs.nixlore.dev>
References: <305844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305844#issuecomment-2081494459
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been trying this out. It generally works, but I get an error when my machine starts up:
```
systemd[1]: Started 464XLAT CLAT daemon.
clatd[1537]: Starting clatd v1.6 by Tore Anderson <tore@fud.no>
clatd[1537]: Using PLAT (NAT64) prefix: 64:ff9b::/96
clatd[1641]: RTNETLINK answers: Network is unreachable
clatd[1537]: <error> get_plat_dev(): 'ip -6 route get 64:ff9b::' failed
systemd[1]: clatd.service: Main process exited, code=exited, status=1/FAILURE
systemd[1]: clatd.service: Failed with result 'exit-code'.
```
Everything works fine after manually restarting the service. This machine has a straightforward SLAAC setup with NetworkManager.

I see that you have `After=network-online.target`. Do you also need `Wants`? [This article](https://www.freedesktop.org/wiki/Software/systemd/NetworkTarget/) suggests it.
