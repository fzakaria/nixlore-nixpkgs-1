From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-artist-pro-14-gen-2-driver: init at 4.0.4-240815
Date: Mon, 04 Nov 2024 19:41:39 +0000
Message-ID: <347984.c2455554099@nixpkgs.nixlore.dev>
In-Reply-To: <347984@nixpkgs.nixlore.dev>
References: <347984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347984#issuecomment-2455554099
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct me if I'm wrong but I don't think I am able to test it because it is a module.

You're right, you can't use NixOS modules on non-NixOS systems. The `programs.xppen` module installs some config files to `/var/lib/pentablet/conf/xppen/`, if you can do that step manually on Arch then running the `xppen_4` package should have a similar result to running it on NixOS, but doing a more "end-to-end" test with the NixOS module would be preferred.

> I did think about setting up a virtual machine to test it but vbox doesn't want to accept my tablet (this may be vbox issue or it might be specific to me).

I'm not too familiar with VirtualBox (or virtualisation in general), but once I passed through an FPGA board using VMWare Workstation without any extra config, just clicking on the board in Devices worked well. If you want to continue your VM attempt, can you see the tablet with `sudo hwinfo` or in the kernel logs with `sudo dmesg`?

> I am currently still using Arch, I plan to make the switch to NixOS when I have more time; which at this point is looking like it'll be at least a couple months down the line. 
> But I digress, if their is a way for me to test it I would love to help, it's just that things are just really busy for me right now.

I assume many technicalities in the v3 and v4 drivers are similar, so testing both is not *that* mandatory but would be very good. One of the v3 driver testers is giving us great feedback and we can probably find and tackle the issues with them. Thanks for your previous testing and for still being interested, feel free to focus on other things if you are busy. You can always report issues when you'll actually use the driver on NixOS in the future.
