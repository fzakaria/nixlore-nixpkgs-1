From: "thomasfire" <thomasfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Fri, 17 Jan 2025 09:44:08 +0000
Message-ID: <373931.c2597831450@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2597831450
X-GitHub-Login: thomasfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but not why you're doing it

In our original issue the workaround was like this: 
```sh
udevadm trigger
systemctl start network-addresses-greTun.service
```
So it hinted that there is something strange with the udev.
Then I saw that `netwrok-setup.service` depends on both `network-addresses-*` and `systemd-udevd.service`, while there is no indication that addresses should be after udevd, so it could happen in any order. But, since `network-addresses-*`  initially depends on the sys device `sys-subsystem-net-devices-testGreTun.device`, it would mean that  it can get reloaded while udevd is stopped, which gets the sys device timed out.

TBH I'm also not sure if it's most proper solution to this maze
