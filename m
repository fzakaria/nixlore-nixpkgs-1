From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: skip loading key if we already have it
Date: Sun, 02 Jun 2024 16:10:53 +0000
Message-ID: <316695.c2143917360@nixpkgs.nixlore.dev>
In-Reply-To: <316695@nixpkgs.nixlore.dev>
References: <316695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316695#issuecomment-2143917360
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ^ and I believe on non-encrypted systems, this should not be trying to unlock it in the first place.

```
❯  journalctl -b | grep stage-1-init
May 29 00:25:18 Ainz-NIX stage-1-init: [Tue May 28 18:55:08 UTC 2024] Starting systemd-udevd version 255.6
May 29 00:25:18 Ainz-NIX stage-1-init: [Tue May 28 18:55:08 UTC 2024] starting device mapper and LVM...
May 29 00:25:18 Ainz-NIX stage-1-init: [Tue May 28 18:55:09 UTC 2024] waiting for device to appear UUID=7594aea3-de1f-466c-8420-3c7e4997fb34
May 29 00:25:18 Ainz-NIX stage-1-init: [Tue May 28 18:55:09 UTC 2024] Cannot unlock device 7594aea3-de1f-466c-8420-3c7e4997fb34 with path /dev/nvme0n1p7
May 29 00:25:18 Ainz-NIX stage-1-init: [Tue May 28 18:55:09 UTC 2024] mounting UUID=7594aea3-de1f-466c-8420-3c7e4997fb34 on /...
```
