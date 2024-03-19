From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fido2luks: move to by-name & fix build
Date: Tue, 19 Mar 2024 22:10:39 +0000
Message-ID: <297238.c2008231789@nixpkgs.nixlore.dev>
In-Reply-To: <297238@nixpkgs.nixlore.dev>
References: <297238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297238#issuecomment-2008231789
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test the fix for the nixosTest, but I managed to reproduce the issue on x86_64-linux by adding another USB controller with the wrong speed.
So I now specifically specify the CanoKey to use the usb-bus.0 bus which is controlled by the UHCI Controller which has the same speed as CanoKey ("full speed").
https://qemu-project.gitlab.io/qemu/system/devices/usb.html#ehci-controller-support
