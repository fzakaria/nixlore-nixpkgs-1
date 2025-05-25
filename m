From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fails to register boot loader on nixos-unstable
Date: Sun, 25 May 2025 01:43:42 +0000
Message-ID: <410673.c2907548542@nixpkgs.nixlore.dev>
In-Reply-To: <410673@nixpkgs.nixlore.dev>
References: <410673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410673#issuecomment-2907548542
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I've figured out the root cause of the problem. I think the script which deploys the boot loader isn't running as if I try to disable systemd-boot and enable Limine in a build after using systemd-boot, the system still boots to systemd-boot. I'm unable to extract a log however, but the I believe the fault is localized somewhere in the limine-install.py file.
