From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hostapd: remove managementFrameProtection in favour of clearer default
Date: Fri, 17 Nov 2023 11:54:33 +0000
Message-ID: <263138.c1816258414@nixpkgs.nixlore.dev>
In-Reply-To: <263138@nixpkgs.nixlore.dev>
References: <263138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263138#issuecomment-1816258414
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report, @gauravjuvekar.

I confirmed that I'm able to connect via Android to my wpa2-sha256 hostapd (PC Engines APU, `Qualcomm Atheros QCA986x/988x 802.11ac Wireless Network Adapter`), so this thankfully doesn't impact all APs and Android clients.

This PR makes hostapd more permissive, by enabling rather than requiring MFP. It's surprising that making hostapd more permissive breaks Raspberry Pi 4 when used as an AP, in the way that we see: Android recognizes the AP as an EAP-PEAP AP.

I had a look into this, and found some related issues to the Raspbery Pi WiFi firmware, but it's difficult to conclude they're the cause, since there's so much fragmentation in which kernel and firmware (mainline vs vendor) is used for Raspberry Pi 4. I'm not very familiar with this space.

Some similar sounding issues, relating to a firmware bug around Raspberry Pi's MFP support:

* https://github.com/RPi-Distro/firmware-nonfree/issues/34#issuecomment-1540014909
* https://github.com/raspberrypi/linux/issues/3619

I see also that:

* nixos-hardware recommends a vendor kernel: https://github.com/NixOS/nixos-hardware/blob/5689f3ebf899f644a1aabe8774d4f37eb2f6c2f9/raspberry-pi/4/default.nix#L22
*  you use a mainline kernel : https://github.com/gauravjuvekar/nixos_root-rpi/blob/bca36fdcc2e52889fc17f4469aaacf20551312b3/hardware-configuration.nix#L46

Is it worth trying to use the vendor kernel, and possibly the rest of nixos-hardware's `<nixos-hardware/raspberry-pi/4>`, to see if that fixes the issue?
