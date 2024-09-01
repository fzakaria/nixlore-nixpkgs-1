From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.systemd-initrd-luks-fido2: fix test on aarch64-linux
Date: Sun, 01 Sep 2024 04:51:03 +0000
Message-ID: <297308.c2323166656@nixpkgs.nixlore.dev>
In-Reply-To: <297308@nixpkgs.nixlore.dev>
References: <297308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297308#issuecomment-2323166656
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is the error message on fail:
> 
> > `qemu-system-aarch64: -device canokey,file=/tmp/canokey-file: Warning: speed mismatch trying to attach usb device "CanoKey QEMU" (full speed) to bus "usb0.0", port "3" (high speed)`
> 
> https://logs.ofborg.org/?key=nixos/nixpkgs.97238&attempt_id=1159be80-378f-4fd0-8831-3bb50ab4680b
> 
> My Understanding of the Issue is: The test failed because `qemu-system-aarch64` apparently has different USB controllers enabled by default, resulting in a "speed mismatch" between the USB controller and CanoKey that only occurred on aarch64. I could reproduce the issue on x86_64 by enabling the EHCI controller and then fix the issue by specifying which USB bus to use for the CanoKey. This didn't fully fix the issue on my first attempt, because the UCHI controller enabled by `-usb` doesn't have the same bus name on `aarch64` and `x86_64`. While `bus=usb-bus.0` worked on `x86_64`,
> 
> > `qemu-system-aarch64: -device canokey,bus=usb-bus.0,file=/tmp/canokey-file: Bus 'usb-bus.0' not found`
> 
> https://logs.ofborg.org/?attempt_id=cdeb56ee-920d-4755-b173-9ae78d61ce68&key=nixos%2Fnixpkgs.297238
> 
> The final solution now manually enables the OHCI controller (which is similar UHCI, idk) and assigns it the `id` aka bus name `usb-bus`, so it works the same under both architectures.


Please add this to the commit message,  I'll do it later and then merge if you dont.
