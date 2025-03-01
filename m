From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use fingerprint for reader `10a5:9800`
Date: Sat, 01 Mar 2025 11:57:52 +0000
Message-ID: <324624.c2692168723@nixpkgs.nixlore.dev>
In-Reply-To: <324624@nixpkgs.nixlore.dev>
References: <324624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324624#issuecomment-2692168723
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

can i rewrite /etc/udev/rules.d/60-libfprint-2-device-fpc.rules
```
# FPC Sensors
SUBSYSTEM=="usb", ATTRS{idVendor}=="10a5", ATTRS{idProduct}=="9800", ATTRS{dev}=="*", TEST=="power/control", ATTR{power/control}="auto"
SUBSYSTEM=="usb", ATTRS{idVendor}=="10a5", ATTRS{idProduct}=="9800", ENV{LIBFPRINT_DRIVER}="FPC Sensors"
```
with 27c6:5125 ?
