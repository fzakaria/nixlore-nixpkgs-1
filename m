From: "joshprk" <joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/limine: fails to register boot loader on nixos-unstable
Date: Sun, 25 May 2025 00:48:01 +0000
Message-ID: <410673.c2907531512@nixpkgs.nixlore.dev>
In-Reply-To: <410673@nixpkgs.nixlore.dev>
References: <410673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410673#issuecomment-2907531512
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done further testing and found that all combinations of these boolean options do not work:

config.boot.initrd.systemd.enable = {true, false}
config.boot.plymouth.enable = {true, false}

However, removing limine (and using systemd-boot) does work regardless of plymouth and systemd initrd. I have also made sure that secure boot is also fully disabled and not in setup mode. 

Referencing #408387 to keep things organized

EDIT: I've also looked through the nixos/config/boot difference between the broken and unbroken revs, and nothing except the secure boot PR seems to have changed. However, I also doubt that's the cause for this problem because all the changes are guarded by the ``config.boot.loader.limine.secureBoot.enable`` option, so I'm not completely sure what's wrong.
