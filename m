From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network: make network setup service do not depend on udev, and fix typo with greTunnels
Date: Thu, 16 Jan 2025 07:53:16 +0000
Message-ID: <373931.c2594753831@nixpkgs.nixlore.dev>
In-Reply-To: <373931@nixpkgs.nixlore.dev>
References: <373931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373931#issuecomment-2594753831
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> udevd service gets loaded after addresses service, which causes addresses service to wait for the device until failed.

I'm not sure what's exactly happening here. Are you saing the network-addresses-* services are timing out because the device units take too long to (re)appear? If so, why would adding a `Requires=systemd-udev.service` change anything?

Anyway, this doesn't feel right to me: the service depends on a device being available, the fact those units are implemented using udev events is an implementation detail. This looks more like a bug in systemd, if anything.
