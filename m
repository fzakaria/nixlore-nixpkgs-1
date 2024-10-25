From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] usbipd: add usbipd service with autobind
Date: Fri, 25 Oct 2024 16:18:24 +0000
Message-ID: <348301.c2438245540@nixpkgs.nixlore.dev>
In-Reply-To: <348301@nixpkgs.nixlore.dev>
References: <348301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348301#issuecomment-2438245540
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar module for running usbip in my internal repos, this implementation this looks fairly similar.

One issue I can spot is that this setup does not work if you own or use more than 1 device with the same productId / vendorId, which is suprisingly common if you use more than 1 yubikey.

You would be unable to bind more than 1 device, and only the first plugged in device would be bound (and the other ignored).
